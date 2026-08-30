public class CustomMergeIterator implements Iterator<string>{ 
    
    private list<string>  TobeMergeRec;
    private Integer currentIndex;
    
    
    public CustomMergeIterator(list<string> TobeMergeRec){
        this.currentIndex = 0;
        this.TobeMergeRec = TobeMergeRec;
    }
    
    public Boolean hasNext(){ 
        return currentIndex < TobeMergeRec.size();
    }    
    
    public string Oldnext(){
        if(hasNext()) {
            return TobeMergeRec[currentIndex++];
        } else {
            throw new NoSuchElementException('Iterator has no more elements.');
        }
    } 
    
    public string next(){
        if(hasNext() && currentIndex > 2 )  {return null;} 
        currentIndex++;
        return TobeMergeRec[currentIndex - 1];
    } 
}