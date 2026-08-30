public class TestCSVFile {
    public static void readCSVResource() {          
        StaticResource sr = [SELECT Id, Body FROM StaticResource WHERE Name = 'TestMergeNov24' LIMIT 1];
        String body = sr.Body.toString();
        
        //  Blob csvBlob = Blob.valueOf(body);
        List<SObject> rcvdVal = CSVReader.parseCSV(body);
        map<string,string> recval =  CSVReader1.parseCSV(body);
        list<string> TobeMergeRecIds = new list<string>();
        
        for (String MasterRecId : recval.keySet()) {
            
            String DupRecId  = recval.get(MasterRecId);
            system.debug('CSV Details_MasterRecId: '+  MasterRecId);
            system.debug('CSV Details_DupRecId: '+  DupRecId);
            TobeMergeRecIds.add('MasRecId:'+MasterRecId+'::DupRecId:'+DupRecId);
            
        }
        
        // SSSCsvReader bodyAccSR_csvR = new SSSCsvReader(body);
        //   String[] bodyAccSR_line = bodyAccSR_csvR.readLine();
        system.debug('CSV Details: '+ body);
        system.debug('CSV Details: '+  rcvdVal);
        system.debug('CSV Details_new: '+  recval);
        // system.debug('CSV Details: '+ body);
        // system.debug('CSV Details1_body: '+ bodyAccSR_csvR);
        //  system.debug('CSV Details2_LineSize: '+ bodyAccSR_line.size());
        // system.debug('CSV Details3_FirstLine: '+ bodyAccSR_line[0]);
        //  system.debug('CSV Details4: '+ bodyAccSR_line[1]);
        
    }
    
    
}