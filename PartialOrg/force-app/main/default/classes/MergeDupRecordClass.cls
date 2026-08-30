public class MergeDupRecordClass implements Database.Batchable<string>{
    
 
    
   public Iterable<string> start(Database.BatchableContext info){
        system.debug('Batch Started: ');
       CustomMergeIterable CusMergeIterable = new CustomMergeIterable();

       Iterator<string> chk = CusMergeIterable.iterator();
       system.debug('Batch Started Result: '+chk);
       
       return new CustomMergeIterable();
   }
   public void execute(Database.BatchableContext info, list<string> scope){
       List<string> accsToMerge = new List<string>();
	   system.debug('Details of Scope: '+ scope);
	   //Master Account
	   
	   //Duplicate Account
	   
	   //Merge
	   
	 /*  
       for(String acc : scope){
           acc.Name = 'changed';
           acc.NumberOfEmployees = 69;
           accsToUpdate.add(acc);
       }
       update accsToUpdate;
*/
   }
   public void finish(Database.BatchableContext info){
   }
  

}