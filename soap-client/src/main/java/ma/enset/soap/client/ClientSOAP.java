package ma.enset.soap.client;

import java.util.List;

import ma.enset.soap.client.proxy.BanqueService;
import ma.enset.soap.client.proxy.BanqueWS;
import ma.enset.soap.client.proxy.Compte;

/**
 * Client SOAP Java (point 5 du TP).
 * Les classes du package "proxy" ont été générées à partir du WSDL avec wsimport.
 * Le serveur (projet soap-server) doit être démarré avant de lancer ce client.
 */
public class ClientSOAP {

    public static void main(String[] args) {
        // Le proxy (stub) cache tout le travail SOAP : création de l'enveloppe XML,
        // envoi HTTP, puis lecture de la réponse.
        BanqueService proxy = new BanqueWS().getBanqueServicePort();

        // 1. Conversion euro -> DH
        double montant = 100;
        System.out.println(montant + " EUR = " + proxy.conversionEuroToDH(montant) + " DH");

        // 2. Consulter un compte
        Compte compte = proxy.getCompte(2);
        System.out.println("\nCompte n° " + compte.getCode());
        System.out.println("  Solde : " + compte.getSolde());
        System.out.println("  Date de création : " + compte.getDateCreation());

        // 3. Consulter la liste des comptes
        List<Compte> comptes = proxy.listComptes();
        System.out.println("\nListe des comptes :");
        for (Compte c : comptes) {
            System.out.println("  " + c.getCode() + " | " + c.getSolde() + " DH");
        }
    }
}
