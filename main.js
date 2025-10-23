const { PrismaClient } = require('@prisma/client');
const prisma = new PrismaClient();



async function createDepartment(id,department,location){
    const newdepartment=await prisma.department.create({
    data:{
        id,
        department,
        location,
    }
    })
      
    }
    

createDepartment("DPT001", "Computer Science", "Nairobi Campus");
createDepartment("DPT002", "Information Technology", "Mombasa Campus");
createDepartment("DPT003", "Software Engineering", "Kisumu Campus");
createDepartment("DPT004", "Cyber Security", "Eldoret Campus");
createDepartment("DPT005", "Business Studies", "Nakuru Campus");
createDepartment("DPT006", "Business and Finance", "Kisii Campus");