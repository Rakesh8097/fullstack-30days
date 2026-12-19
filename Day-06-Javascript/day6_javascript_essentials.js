// Scope : The Scope in JavaScript refers to the context or environment 
//         in which a variable or function is declared and can be accessed. 
//         JavaScript uses function-based scope meaning variables declared inside 
//         a function are locally scoped in while variables declared outside any 
//         function have global scope

//Global scop : 
// let message = "Hello my name is RAkesh Nayak"
//  function f1(){
//     message = "Hello Wprld";
//     console.log(message);
//  }
//  f1();
//  console.log(message);

 // Closures : The Closures occur in JavaScript when a function "remembers" its 
 //            lexical scope even if it's executed the outside that scope. In 
 //            other words, a closure allows a function to access variables from its 
 //            containing function and even after the containing function has finished 
 //            executing.
//  function f1(){
//      let name = "Rakesh";
//      function f2(){
//         console.log("Hello "+name+" !");
//      }
//      return f2();
//  }
// let a = f1();
// a();
// function counter() {
//     let count = 0;

//     return function() {
//         count++;
//         console.log(count);
//     };
// }

// let result = counter();

// result(); // 1
// result(); // 2
// result(); // 3
//Important: The inner function remembers the count variable even after counter() 
//           has finished executing. This is called a Closure.


//Callback : A callback is a function passed as an argument to another function.
//Important concept:
//- Synchronous code executes first.
//- setTimeout() callbacks execute later through the event loop.
//- Even setTimeout(..., 0) doesn't execute immediately.
// function f1(name,callback){
//     console.log("Hello "+name);
//     callback();
// }
// function sayGoodBy(){
//     console.log("Goodby!");
// }
// f1("Rakesh",sayGoodBy);
//Callback with setTimeout() : 
// console.log("Start")
// setTimeout(function(){
//     console.log("Hello Rakesh!!");
// },2000);
// console.log("End");


// Promises : A Promise is an object representing the eventual success or failure 
// of an asynchronous operation.
//There are three Promise states:
//State	Meaning
//Pending	Operation is still running
//Fulfilled	Operation completed successfully
//Rejected	Operation failed
// let myPromise = new Promise((resolve,reject)=>{
//     let success = true;
//     if(success){
//         resolve("Data retrive successfully !!")
//     }else{
//         reject("Something went wrong")
//     }
// });
// myPromise.then((result)=>{
//     console.log(result);
// }).catch((error)=>{
//     console.log(error);
// });

// let myPromise = new Promise((resolve,reject)=>{
//     setTimeout(()=>{
//         console.log("Task completed");
//     },3000);
// });
// console.log("Start")
// myPromise.then((result)=>{
//     console.log("result");
// });
// console.log("End");

// try{
//     let age = 15;

//     if(age<18){
//         throw new Error("You are not eligible");
//     }
// }catch(err){
//     console.log(err.message);
// }finally{
//     console.log("Thank you.")
// }


// 1. JSON.stringify()
//      ->Converts a JavaScript object into a JSON string.
//2. JSON.parse()
//      ->Converts a JSON string into a JavaScript object.
// let data = {
//     name : "Rakesh Nayak",
//     course : "Java",
//     age : 25
// }
// const stringData = JSON.stringify(data);
// console.log(typeof stringData);
// const objectData = JSON.parse(stringData);
// console.log(typeof objectData);
// console.log(objectData.name);


async function getUser() {
    try{
        const response = await fetch("https://jsonplaceholder.typicode.com/users");
        if(!response.ok){
            throw new Error("Something went wrong!");
        }
        const data = await response.json();
        console.log(data);
        // console.log(data[0].name);
        // console.log(data[0].email);
    }catch(err){
        console.log(err.message);
    }
}
async function postUser() {
    try{
        const response = await fetch("https://jsonplaceholder.typicode.com/users",
                         {
                            method : "POST",
                            headers : {
                                "Content-Type" : "application/json"
                            },
                            body : JSON.stringify({
                                name : "Biswajit Dash",
                                email : "biswajit@gmail.com"
                            })
                         });
        if(!response.ok){
            throw new Error("Something went wrong!");
        }                 
        const data = await response.json();
        console.log("Data added successfully!!")
        console.log(data);
    }catch(err){
        console.log(err.message);
    }
}
async function main() {
    await postUser();
    await getUser();
}
main();