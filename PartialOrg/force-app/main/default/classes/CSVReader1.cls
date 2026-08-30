public class CSVReader1 {

    

    public static map<string,string>  parseCSV(String csvContent) {

        //List<SObject> records = new List<SObject>();
        //list<list<string>> recVal = new list<list<string>>();
        map<string,string> MergeRecVal = new map<string,string>();
        String[] lines = csvContent.split('\n'); 
        
        lines.remove(0);

        

        for (String line : lines) {

            String[] values = line.split(','); 

            

            // Assuming the first column is Account Name, second is Phone

           

           MergeRecVal.put(values[0], values[1]);

            

           

        }
  
        return MergeRecVal;

    }

}