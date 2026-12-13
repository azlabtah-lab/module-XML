package ma.enset.soap.service;

import java.util.Date;
import java.util.List;

import jakarta.jws.WebMethod;
import jakarta.jws.WebParam;
import jakarta.jws.WebService;
import ma.enset.soap.model.Compte;

/**
 * Web service SOAP de la banque.
 * Chaque méthode @WebMethod devient une "operation" dans le WSDL.
 */
@WebService(
    serviceName = "BanqueWS",
    targetNamespace = "http://soap.enset.ma/"
)
public class BanqueService {

    /** Taux de conversion utilisé : 1 euro = 10,8 DH. */
    private static final double TAUX_EURO_DH = 10.8;

    private final List<Compte> comptes = List.of(
        new Compte(1, 5000, new Date()),
        new Compte(2, 8500, new Date()),
        new Compte(3, 12000, new Date())
    );

    // 1. Convertir un montant de l'euro en DH
    @WebMethod(operationName = "ConversionEuroToDH")
    public double conversion(@WebParam(name = "montant") double montant) {
        return montant * TAUX_EURO_DH;
    }

    // 2. Consulter un compte à partir de son code
    @WebMethod
    public Compte getCompte(@WebParam(name = "code") int code) {
        return comptes.stream()
            .filter(c -> c.getCode() == code)
            .findFirst()
            .orElseThrow(() -> new RuntimeException("Compte " + code + " introuvable"));
    }

    // 3. Consulter la liste des comptes
    @WebMethod
    public List<Compte> listComptes() {
        return comptes;
    }
}
