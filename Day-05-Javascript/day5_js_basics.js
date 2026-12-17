const books = [
    {
        id: 1,
        title: "JavaScript Basics",
        category: "Programming",
        price: 500,
        available: true,
        dueDate: "2026-12-20"
    },
    {
        id: 2,
        title: "React Complete Guide",
        category: "Programming",
        price: 700,
        available: false,
        dueDate: "2026-12-15"
    },
    {
        id: 3,
        title: "Database Management",
        category: "Database",
        price: 600,
        available: true,
        dueDate: "2026-12-18"
    },
    {
        id: 4,
        title: "Node.js Guide",
        category: "Programming",
        price: 800,
        available: false,
        dueDate: "2026-12-22"
    },
    {
        id: 5,
        title: "SQL Mastery",
        category: "Database",
        price: 450,
        available: true,
        dueDate: "2026-12-10"
    }
];

books.forEach(element => {
    console.log(element);
});

const item = books.filter(element=>{
   return element.category==="Programming";
});
console.log(item);

const item2 = books.filter(element=>{
    return element.price >= 500
});
console.log(item2);

const item3 = books.find(element=>{
    return element.title == "React Complete Guide";
})
console.log(item3);

const item4 = books.map(element=>{
    return element.title;
})
console.log(item4);

const total = books.reduce((sum,element)=>{
    return sum = sum+element.price;
},0);
console.log(total);

const total2 = books.reduce((sum,element)=>{
    if(element.available === false){
        return sum + element.price;
    }
    return sum;
},0);
console.log(total2);

const item5 = books.sort((a,b)=>{
    return a.price - b.price;
});
console.log(item5);

const item6 = books.sort((a,b)=>{
    return new Date(a.dueDate) - new Date(b.dueDate);
});
console.log(item6);

const item7 = books.reduce((sum,element)=>{
    if(element.available === true){
        sum.available++;
    }else{
        sum.unavailable++;
    }
    
    return sum;
},{available : 0,
    unavailable : 0
  }
);
console.log(item7);

const item8 = books.reduce((sum,element)=>{
    const category = element.category;
    if(!sum[category]){
        sum[category] = [];
    }
    sum[category].push(element);
    return sum;
},{});
console.log(item8);

const categories = [
    "Programming",
    "Database",
    "Programming",
    "Java",
    "Database"
];
const item9 = [new Set(categories)];
console.log(item9);

const {title,price,category} = books[0];
console.log(title);
console.log(price);
console.log(category);

function calculateFine(daysLate,finePerDay){
    return daysLate * finePerDay;
}
console.log(calculateFine(5,10));