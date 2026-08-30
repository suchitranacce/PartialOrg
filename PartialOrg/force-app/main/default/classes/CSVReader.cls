public class CSVReader {

    

    public static  List<SObject>  parseCSV(String csvContent) {

        List<SObject> records = new List<SObject>();
        list<list<string>> recVal = new list<list<string>>();
        list<string> recvalues = new list<string>();
        String[] lines = csvContent.split('\n'); 

        

        for (String line : lines) {

            String[] values = line.split(','); 

            

            // Assuming the first column is Account Name, second is Phone

            Account acc = new Account();

            acc.Name = values[0];

            acc.Phone = values[1]; 

            

            records.add(acc);

        }
  
        return records;

    }

}