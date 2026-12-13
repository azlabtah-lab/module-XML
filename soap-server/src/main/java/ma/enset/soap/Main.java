package ma.enset.soap;

import jakarta.xml.ws.Endpoint;
import ma.enset.soap.service.BanqueService;

/**
 * Déploie le web service avec le serveur JAX-WS intégré (point 2 du TP).
 */
public class Main {

    public static void main(String[] args) {
        String url = "http://0.0.0.0:8080/";

        Endpoint.publish(url, new BanqueService());

        System.out.println("=================================");
        System.out.println("   WEBSERVICE BANCAIRE ENSET");
        System.out.println("=================================");
        System.out.println("Serveur demarre !");
        System.out.println("WSDL : http://localhost:8080/?wsdl");
        System.out.println("=================================");
    }
}
