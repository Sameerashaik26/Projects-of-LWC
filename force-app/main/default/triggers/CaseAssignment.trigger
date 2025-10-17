trigger CaseAssignment on Case (before insert) {
     Id highpriorityQueueId = [SELECT Id From Group WHERE Name='High Priority Queue'And Type='Queue' LIMIT 1].Id;
    for(case c:Trigger.new){
        if(c.priority=='High'){
            c.ownerId=highpriorityQueueId;
        }
    }

}