trigger trigger_task_3_case on Case (before insert, before update) {
     for (case c: Trigger.new) {
        if(c.Status == 'Closed' && c.Description == null){
         c.addError('case cant be closed if descrption is empty');

        }

     }
  }