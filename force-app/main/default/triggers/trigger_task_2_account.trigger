trigger trigger_task_2_account on Account (after insert, after update) {
    List<Contact> con = new List<Contact>();
     for (Account acc: Trigger.new){
          integer i=0;
         if (acc.Industry == 'Banking') {
            Contact c = new Contact();
            c.LastName='contact'+ i;
            c.AccountId=acc.Id;
              con.add(c);
               i+=1;
   }
}
          if(!con.isEmpty()){
           insert con; 
   }
}