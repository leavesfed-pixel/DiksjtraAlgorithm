The objective of this folder is to simply find the possible paths between the parts and transform these 
paths and parts into a graph that consists of Nodes and the links between them. 

It does not find the shortest possible path yet. 

In the book, the diagrams assume you already know the connections between the nodes. 
For example: 

You know A connects to B and C 
You know B connects to E and D 
You know C connects to E and F 

And so on. 

So this folder consists of scripts that aim to establish that connection. 

The basic principle is simple: 
--------------------------------
- The nodes act as parts inside of the game. 
- Each part must have a unique Name as that will behave as its identifier. 
- You can store attributes for each part. 
- Each part must store a string of the parts it connects to as an attribute. 

Example: 
PartA has an attribute called "Connections" 
Connections stores the string "BC" 

Once all connections are found, the script will draw lines to represent them inside of the game. 
