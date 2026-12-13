# Activité pratique n° 4 — Web services SOAP (JAX-WS)

Web service bancaire SOAP développé avec JAX-WS (`jaxws-ri 4.0.5`) et Java 21.

```text
devoir-4/
├── soap-server/   → le web service + le serveur JAX-WS (points 1 et 2)
├── soap-client/   → le client SOAP Java généré à partir du WSDL (point 5)
└── tests-soap/    → requêtes / réponses SOAP utilisées pour les tests (point 4)
```

## 1. Création du web service

Classe [`BanqueService`](soap-server/src/main/java/ma/enset/soap/service/BanqueService.java),
annotée avec `@WebService`. Chaque méthode `@WebMethod` devient une opération SOAP :

| Opération SOAP        | Méthode Java                         | Rôle                                  |
|-----------------------|--------------------------------------|---------------------------------------|
| `ConversionEuroToDH`  | `double conversion(double montant)`  | Convertir un montant d'euros en DH (taux 10,8) |
| `getCompte`           | `Compte getCompte(int code)`         | Consulter un compte à partir de son code |
| `listComptes`         | `List<Compte> listComptes()`         | Consulter la liste des comptes        |

La classe [`Compte`](soap-server/src/main/java/ma/enset/soap/model/Compte.java)
(`code`, `solde`, `dateCreation`) est annotée JAXB : JAXB la transforme en XML dans
les messages SOAP.

## 2. Déploiement avec un simple serveur JAX-WS

La classe [`Main`](soap-server/src/main/java/ma/enset/soap/Main.java) publie le service
avec `Endpoint.publish(...)`, sans serveur d'application :

```bash
cd soap-server
mvn compile exec:java
```

Le service répond alors sur `http://localhost:8080/`.

## 3. Consultation et analyse du WSDL

Dans un navigateur : <http://localhost:8080/?wsdl>
(le schéma des messages est à l'adresse <http://localhost:8080/?xsd=1>).
Une copie est disponible dans
[`soap-client/src/main/resources/wsdl`](soap-client/src/main/resources/wsdl).

Analyse des sections du WSDL :

- **`types`** : importe le schéma XSD (`?xsd=1`) qui décrit les éléments échangés.
  On y retrouve le type complexe `compte` (`code` : `xs:int`, `solde` : `xs:double`,
  `dateCreation` : `xs:dateTime`) et, pour chaque opération, un élément de requête
  et un élément de réponse (`getCompte` / `getCompteResponse`, etc.).
- **`message`** : 6 messages, un message d'entrée et un message de sortie par opération.
- **`portType` `BanqueService`** : l'interface abstraite du service, avec les 3 opérations
  `ConversionEuroToDH`, `getCompte` et `listComptes`.
- **`binding` `BanqueServicePortBinding`** : lie le `portType` au protocole SOAP sur HTTP,
  en style `document` / `literal`.
- **`service` `BanqueWS`** : donne l'adresse réelle du service
  (`soap:address location="http://localhost:8080/"`).

## 4. Tests des opérations (SoapUI / Oxygen)

Dans SoapUI : *File → New SOAP Project*, coller l'URL du WSDL
`http://localhost:8080/?wsdl`. SoapUI génère une requête par opération.

Les requêtes envoyées et les réponses obtenues sont dans [`tests-soap/`](tests-soap) :

| Test | Requête | Réponse obtenue |
|------|---------|-----------------|
| Conversion de 100 € | [1-conversion-request.xml](tests-soap/1-conversion-request.xml) | `1080.0` |
| Compte n° 2 | [2-getCompte-request.xml](tests-soap/2-getCompte-request.xml) | code 2, solde 8500.0 |
| Liste des comptes | [3-listComptes-request.xml](tests-soap/3-listComptes-request.xml) | 3 comptes |
| Compte inexistant (99) | [4-getCompte-erreur-request.xml](tests-soap/4-getCompte-erreur-request.xml) | `SOAP Fault` : « Compte 99 introuvable » |

Exemple, requête `getCompte` :

```xml
<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/"
                  xmlns:ws="http://soap.enset.ma/">
   <soapenv:Header/>
   <soapenv:Body>
      <ws:getCompte>
         <code>2</code>
      </ws:getCompte>
   </soapenv:Body>
</soapenv:Envelope>
```

Réponse :

```xml
<S:Envelope xmlns:S="http://schemas.xmlsoap.org/soap/envelope/">
  <S:Body>
    <ns2:getCompteResponse xmlns:ns2="http://soap.enset.ma/">
      <return>
        <code>2</code>
        <solde>8500.0</solde>
        <dateCreation>2026-12-13T12:14:35.492Z</dateCreation>
      </return>
    </ns2:getCompteResponse>
  </S:Body>
</S:Envelope>
```

## 5. Client SOAP Java

Les classes du proxy (package `ma.enset.soap.client.proxy`) ont été générées à partir
du WSDL avec l'outil `wsimport` de JAX-WS (serveur démarré) :

```bash
wsimport -keep -Xnocompile -s src/main/java -p ma.enset.soap.client.proxy http://localhost:8080/?wsdl
```

La classe [`ClientSOAP`](soap-client/src/main/java/ma/enset/soap/client/ClientSOAP.java)
utilise ce proxy comme un objet Java normal :

```java
BanqueService proxy = new BanqueWS().getBanqueServicePort();
proxy.conversionEuroToDH(100);
proxy.getCompte(2);
proxy.listComptes();
```

Exécution (le serveur doit être démarré) :

```bash
cd soap-client
mvn compile exec:java
```

Sortie obtenue ([sortie-client.txt](tests-soap/sortie-client.txt)) :

```text
100.0 EUR = 1080.0 DH

Compte n° 2
  Solde : 8500.0
  Date de création : 2026-12-13T12:14:35.492Z

Liste des comptes :
  1 | 5000.0 DH
  2 | 8500.0 DH
  3 | 12000.0 DH
```
