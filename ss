#include <stdio.h>
#include <stdlib.h>

struct Employee {
    char ssn[15], name[50], dept[30], phone[15];
    char desig[40];
    float sal;
    struct Employee *llink, *rlink;
};
typedef struct Employee emp;


#define Accept(X) do { \
    printf("Enter SSN: "); \
    scanf("%s", (X)->ssn); \
    printf("Enter Name: "); \
    scanf(" %[^\n]", (X)->name); \
    printf("Enter Department: "); \
    scanf(" %[^\n]", (X)->dept); \
    printf("Enter Designation: "); \
    scanf("%s", (X)->desig); \
    printf("Enter Salary: "); \
    scanf("%f", &((X)->sal)); \
    printf("Enter Phone: "); \
    scanf("%s", (X)->phone); \
    (X)->llink = (X)->rlink = NULL; \
} while(0)

#define Display(T) do { \
    printf("%s | %s | %s | %s | %s | %.2f\n", \
        (T)->ssn, (T)->name, (T)->dept, \
        (T)->phone, (T)->desig, (T)->sal); \
} while(0)


emp* createEmployee(emp *);
void display(emp *);
emp* insertFront(emp *);
emp* insertEnd(emp *);
emp* deleteFront(emp *);
emp* deleteEnd(emp *);

int main()
{
    emp *first = NULL;
    int ch;

    for (;;)
    {
        printf("\n*** Employee Record Management System ***\n");
        printf("1. Create list with N employees (End insertion)\n");
        printf("2. Display and count nodes\n");
        printf("3. Insert employee at the end\n");
        printf("4. Delete employee from the end\n");
        printf("5. Insert employee at the front\n");
        printf("6. Delete employee from the front\n");
        printf("7. Exit\nChoice: ");
        scanf("%d", &ch);

        switch (ch)
        {
        case 1: first = createEmployee(first); break;
        case 2: display(first); break;
        case 3: first = insertEnd(first); break;
        case 4: first = deleteEnd(first); break;
        case 5: first = insertFront(first); break;
        case 6: first = deleteFront(first); break;
        case 7: return 0;
        default: printf("Invalid choice\n");
        }
    }
}


void display(emp *head)
{
    int cnt = 0;
    if (head == NULL)
    {
        printf("No Employee records available.\n");
        return;
    }

    emp *temp = head;
    printf("\n--- Employee Records (First to Last) ---\n");
    for (; temp->rlink != NULL; temp = temp->rlink, cnt++)
        Display(temp);

    Display(temp);
    cnt++;

    printf("\n--- Employee Records (Last to First) ---\n");
    for (; temp != NULL; temp = temp->llink)
        Display(temp);

    printf("\nTotal number of nodes: %d\n", cnt);
}


emp* createEmployee(emp *first)
{
    emp *newEmp, *last = NULL;
    int n, i;

    printf("Enter number of employees: ");
    scanf("%d", &n);

    for (i = 0; i < n; i++)
    {
        newEmp = (emp*)malloc(sizeof(emp));
        Accept(newEmp);

        if (first == NULL)
        {
            first = last = newEmp;
        }
        else
        {
            last->rlink = newEmp;
            newEmp->llink = last;
            last = newEmp;
        }
    }
    return first;
}


emp* insertFront(emp *head)
{
    emp *temp = (emp*)malloc(sizeof(emp));
    Accept(temp);

    if (head != NULL)
    {
        temp->rlink = head;
        head->llink = temp;
    }
    return temp;
}


emp* insertEnd(emp *head)
{
    emp *newEmp = (emp*)malloc(sizeof(emp));
    Accept(newEmp);

    if (head == NULL)
        return newEmp;

    emp *temp = head;
    while (temp->rlink != NULL)
        temp = temp->rlink;

    temp->rlink = newEmp;
    newEmp->llink = temp;
    return head;
}


emp* deleteFront(emp *head)
{
    if (head == NULL)
    {
        printf("List is empty.\n");
        return NULL;
    }

    emp *temp = head;
    head = head->rlink;
    if (head != NULL)
        head->llink = NULL;

    Display(temp);
    free(temp);
    return head;
}


emp* deleteEnd(emp *head)
{
    if (head == NULL)
    {
        printf("List is empty.\n");
        return NULL;
    }

    emp *cur = head, *prev = NULL;
    while (cur->rlink != NULL)
    {
        prev = cur;
        cur = cur->rlink;
    }

    Display(cur);
    free(cur);

    if (prev == NULL)
        return NULL;

    prev->rlink = NULL;
    return head;
}



pg 8
#include<stdio.h>  
#include<stdlib.h>  
#include<string.h> 
typedef struct tree  
{  
  char isbn[14],btitle[40];  
  struct tree *rlink, *llink;  
} 
TNODE;  
TNODE* insert(TNODE * );  
void inorder(TNODE * );  
void preorder(TNODE * );  
void postorder(TNODE * );  
int search(TNODE * , char *);  
 
#define TRAVERSE(a,b,c)              \
do {                                \
    if ((a) == NULL)                \
        printf("Tree is empty\n");  \
    else {                          \
        printf("%s", c);            \
        b(a);                       \
    }                               \
} while(0)

          
int main()  
{  
  TNODE *root= NULL;  
  int choice, ele, flag;  
  char isbn[14]; 
   
  for(;;)  
  {  
    printf("Enter\n1. Insert\n2. Inorder\n"); 
    printf("3. Preorder\n4. Postorder\n5. Search\n"); 
    printf("6. Exit\nChoice: ");  
    scanf("%d", &choice);  
    switch(choice)  
    {  
      case 1: root=insert(root); break;  
      case 2: TRAVERSE(root,inorder,"Inorder Traversal\n"); 
              break;  
               
      case 3: TRAVERSE(root,preorder,"Preorder Traversal\n"); 

              break;  
               
     case 4: TRAVERSE(root,postorder,"Postorder Traversal\n"); 
              break; 
               
       case 5: printf("Enter the node to be searched:\n");  
               scanf("%s", isbn);  
               flag = search(root, isbn);  
               if(flag==-1)  
                 printf("Unsuccessful search!!!\n");  
               else  
                 printf("Successful search!!!\n"); 
               break;  
        case 6: exit(0);  
    }  
  }  
} 
 
int search(TNODE * root, char * key)  
{  
  if(root!=NULL)  
  {  
    if(strcmp(key,root->isbn) == 0)  
      return 1;  
    if(strcmp(key,root->isbn) < 0) 
      return search(root->llink, key);  
    return search(root->rlink, key);  
  }  
  return -1;  
}  
void preorder(TNODE * root)  
{  
  if(root!=NULL)  
  {     
     printf("%s:%s\n", root->isbn,root->btitle);   
    preorder(root->llink);  
    preorder(root->rlink);  
  }  
}  
 
void postorder(TNODE * root)  

{  
  if(root!=NULL)  
  {  
    postorder(root->llink);  
    postorder(root->rlink);  
     printf("%s:%s\n", root->isbn,root->btitle);   
  }  
} 
 
void inorder(TNODE * root) 
{ 
  if(root!=NULL)  
  {  
    inorder(root->llink);  
    printf("%s:%s\n", root->isbn,root->btitle);  
    inorder(root->rlink);  
  }  
} 
 
 
TNODE * insert(TNODE * root)  
{  
  int n,i,flag,cv;    
  TNODE*temp,*prev,*newN;  
  TNODE t={.rlink=NULL,.llink=NULL}; 
   
  printf("Enter number of nodes\n");  
  scanf("%d",&n);  
 
  for(i=0;i<n;i++)  
  {  
     printf("Enter ISBN and Book-Title:\n");  
     scanf("%s", t.isbn);  
     scanf(" %s", t.btitle); 
     newN= malloc(sizeof(TNODE)); 
     (*newN) = t;  
      
     if(root==NULL)  
     { root=newN; continue; }  
      
     prev=root; temp = root; flag=0;  
                                                
     while(temp!=NULL)  
     {  
        prev=temp;  
        cv=strcmp(t.isbn,temp->isbn); 
         
        if (cv==0)  
        {  
          printf("Redundant data\n");  
          flag=1;  
          break;  
        }  
        if(cv<0)  
          temp = temp->llink;  
        else  
          temp = temp->rlink;  
     }  
      
     if (flag==1)  
        continue; 
     if (cv<0)  
       prev->llink = newN;  
     else  
       prev->rlink = newN;  
   }   
   return root;
}





pg 9
#include<stdio.h>  
#include<stdlib.h>  
#define SIZE 20  
void bfs(int, int, int [][SIZE], int []);  
int main() {  
  int n, amat[SIZE][SIZE], source, visited[SIZE]={0}, i, j;  
  printf("Enter number of vertices:\n"); scanf("%d", &n);  
  printf("Enter the adjacency matrix:\n");  
  for(i=0; i<n; i++)  
    for(j=0; j<n; j++)  
      scanf("%d", &amat[i][j]);  
 
  printf("The adjacency matrix is:\n");  
  for(i=0; i<n; i++)  
  {  
    for(j=0; j<n; j++)  
      printf("%d\t", amat[i][j]);  
       
    printf("\n");  
  }  
 
  printf("Give the source:\n");  
  scanf("%d", &source);  
 
  bfs(n, source, amat, visited);  
   
  for(i=0;i<n;i++)  
    if(visited[i]==0)  
      printf("%d is not reachable\n", i);  
    else  
      printf("%d is reachable\n",i);  
  return 0;  
 
 

}  
 
 
void bfs(int n, int source, int amat[][SIZE], int visited[])  
{  
  int q[SIZE], r=0, f=0, u, v;  
  visited[source]=1; q[r]=source;  
  while(f<=r)  
  {  
     u= q[f++];  
     for(v=0;v<n;v++)  
     {  
       if((amat[u][v]==1)&(visited[v]==0))  
       {  
         q[++r]=v;  
         visited[v]=1;  
       } 
     } 
  } 
} 


pg 10
#include <stdio.h> 
#include <stdlib.h> 
 
 
 
 
void linearProbing(int hashTable[], int m, int regNumbers[], int n) { 
    for (int i = 0; i < n; i++) { 
        int key = regNumbers[i]; 
        int hashIndex = key % m; 
        int j = 0; 
 
        while (hashTable[(hashIndex + j) % m] != -1 && j < m) { 
            j++;  // linear probing 
        } 
 
        if (j < m) 
            hashTable[(hashIndex + j) % m] = key; 
        else 
            printf("Hash Table is full! Could not insert %d\n", key); 
    } 
} 
 

void quadraticProbing(int hashTable[], int m, int regNumbers[], int n) { 
    for (int i = 0; i < n; i++) { 
        int key = regNumbers[i]; 
        int hashIndex = key % m; 
        int j = 0; 
 
        while (hashTable[(hashIndex + j * j) % m] != -1 && j < m) { 
            j++;   

        } 
 
        if (j < m) 
            hashTable[(hashIndex + j * j) % m] = key; 
        else 
            printf("Hash Table is full! Could not insert %d\n", key); 
    } 
} 
 

void displayHashTable(int hashTable[], int m) { 
    printf("\nHash Table State:\n"); 
    for (int i = 0; i < m; i++) { 
        if (hashTable[i] == -1) 
            printf("Slot %d : EMPTY\n", i); 
        else 
            printf("Slot %d : %d\n", i, hashTable[i]); 
    } 
} 
 
int main() { 
    int m, n, choice; 
 
    printf("Enter number of storage locations (m): "); 
    scanf("%d", &m); 
 
    printf("Enter number of vehicle registrations to insert: "); 
    scanf("%d", &n); 
 
    int regNumbers[n]; 
    printf("Enter %d vehicle registration numbers (4-digit):\n", n); 
    for (int i = 0; i < n; i++) 
        scanf("%d", &regNumbers[i]); 
 
    int hashTable[m]; 
 
    while (1) { 
      
        for (int i = 0; i < m; i++) 
            hashTable[i] = -1; 
 
        printf("\n==== Vehicle Registration Hashing ====\n"); 
        printf("1. Insert using Linear Probing\n"); 
        printf("2. Insert using Quadratic Probing\n"); 
        printf("3. Exit\n"); 
        printf("Enter your choice: "); 

        scanf("%d", &choice); 
 
        switch (choice) { 
            case 1: 
                linearProbing(hashTable, m, regNumbers, n); 
                displayHashTable(hashTable, m); 
                break; 
            case 2: 
                quadraticProbing(hashTable, m, regNumbers, n); 
                displayHashTable(hashTable, m); 
                break; 
            case 3: 
                exit(0); 
            default: 
                printf("Invalid choice! Try again.\n"); 
        } 
    } 
 
    return 0; 
} 
