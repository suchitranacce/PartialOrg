public class OppTriggerHandler {
    public static void UpdateProbability(list<Opportunity> OppUpd){
        for (Opportunity OppRecUpd: OppUpd){
           OppRecUpd.Probability = 50; 
        }
    }

}