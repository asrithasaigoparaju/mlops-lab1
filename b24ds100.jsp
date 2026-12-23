
async function fetchData() {
    try {

        const response = await fetch(
            "https://jsonplaceholder.typicode.com/users"
        );

     
        if (!response.ok) {
            throw new Error("HTTP Error: " + response.status);
        }

    
        const users = await response.json();

    
        console.log("User Details:");

        users.forEach(user => {
            console.log("ID:", user.id);
            console.log("Name:", user.name);
            console.log("Email:", user.email);
            console.log("City:", user.address.city);
            console.log("----------------------");
        });

    } catch (error) {
     
        console.error("Error fetching data:", error.message);
    }
}


fetchData();
