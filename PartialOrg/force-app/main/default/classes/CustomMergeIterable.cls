public class CustomMergeIterable implements Iterable<string> {
   public Iterator<string> iterator(){
     list<string> TobeMergeRecIds = new list<string>();
     
	  StaticResource sr = [SELECT Id, Body FROM StaticResource WHERE Name = 'TestMergeNov24_2' LIMIT 1];
        String body = sr.Body.toString();
        
         map<string,string> recval =  CSVReader1.parseCSV(body);
		  for (String MasterRecId : recval.keySet()) {
            
            String DupRecId  = recval.get(MasterRecId);
            system.debug('CSV Details_MasterRecId: '+  MasterRecId);
            system.debug('CSV Details_DupRecId: '+  DupRecId);
            TobeMergeRecIds.add('MasRecId:'+MasterRecId+'::DupRecId:'+DupRecId);
            
        }
	 system.debug('CustomMergeIterable: '+ TobeMergeRecIds);
      return new CustomMergeIterator(TobeMergeRecIds);
   }
}