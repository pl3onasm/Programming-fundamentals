$\huge\color{cadetblue}{\text{Problem 1}}$

---------------

$\Large{\color{darkkhaki}\text{Prob 1.1: }}\space{\Large\color{olive}\text{a}}$

```java
// x = A ∧ y = B
.....
// x + 2 * y = A + 3 * B
```

$\quad \lbrace \space x = A \space \land \space y = B \space \rbrace$  
$\qquad \color{darkseagreen} (\space \text{add } 3 * y \text{ to both sides of } x = A \space)$  
$\quad \lbrace \space x + 3 * y = A + 3 * B \space \land \space y = B \space \rbrace$  
$\qquad \color{darkseagreen} (\space \text{prepare } x := x + y \space)$  
$\quad \lbrace \space (x + y) + 2 * y = A + 3 * B \space \rbrace$  
$\space \color{cornflowerblue} x := x + y;$  
$\quad \lbrace \space x + 2 * y = A + 3 * B \space \rbrace$  

<br/>

---------------

$\Large{\color{darkkhaki}\text{Prob 1.2: }}\space{\Large\color{olive}\text{c}}$

```java
// .....
x := x - y;
y := 2 * y;
// x + y > 5
```

$\quad \lbrace \space x + y > 5 \space \rbrace$  
$\qquad \color{darkseagreen} (\space \text{prepare } x := x - y \space)$  
$\quad \lbrace \space (x - y) + 2 * y > 5 \space \rbrace$  
$\space \color{cornflowerblue} x := x - y;$  
$\quad \lbrace \space x + 2 * y > 5 \space \rbrace$  
$\qquad \color{darkseagreen} (\space \text{prepare } y := 2 * y \space)$  
$\space \color{cornflowerblue} y := 2 * y;$  
$\quad \lbrace \space x + y > 5 \space \rbrace$  

<br/>

---------------

$\Large{\color{darkkhaki}\text{Prob 1.3: }}\space{\Large\color{olive}\text{a}}$

```java
// x = 2 * A + B ∧ y = A + 2 * B
.....
// x = A ∧ y = B
```

$\quad \lbrace \space x = 2 * A + B \space \land \space y = A + 2 * B \space \rbrace$  
$\qquad \color{darkseagreen} (\space \text{prepare parallel assignment;} \space$  
$\qquad \color{darkseagreen} \space \space \space \text{form } 2 * x - y \text{ and } 2 * y - x \space)$  
$\quad \lbrace \space 2 * x - y = 2 * (2 * A + B) - (A + 2 * B) \space$  
$\qquad \land \space 2 * y - x = 2 * (A + 2 * B) - (2 * A + B) \space \rbrace$  
$\qquad \color{darkseagreen} (\space \text{simplify both expressions} \space)$  
$\quad \lbrace \space 2 * x - y = 3 * A \space \land \space 2 * y - x = 3 * B \space \rbrace$  
$\qquad \color{darkseagreen} (\space \text{divide by 3} \space)$  
$\quad \lbrace \space (2 * x - y)/3 = A \space \land \space (2 * y - x)/3 = B \space \rbrace$  
$\space \color{cornflowerblue} x,\space y := (2 * x - y)/3,\ (2 * y - x)/3;$  
$\quad \lbrace \space x = A \space \land \space y = B \space \rbrace$  

<br/>

---------------

$\Large{\color{darkkhaki}\text{Prob 1.4: }}\space{\Large\color{olive}\text{b}}$

```java
// .....
x := x - y;
y := x + 2 * y;
// y > 0
```

$\quad \lbrace \space x + y > 0 \space \rbrace$  
$\qquad \color{darkseagreen} (\space \text{prepare } x := x - y \space)$  
$\quad \lbrace \space (x - y) + 2 * y > 0 \space \rbrace$  
$\space \color{cornflowerblue} x := x - y;$  
$\quad \lbrace \space x + 2 * y > 0 \space \rbrace$  
$\qquad \color{darkseagreen} (\space \text{prepare } y := x + 2 * y \space)$  
$\space \color{cornflowerblue} y := x + 2 * y;$  
$\quad \lbrace \space y > 0 \space \rbrace$  

<br/>

---------------

$\Large{\color{darkkhaki}\text{Prob 1.5: }}\space{\Large\color{olive}\text{a}}$

```java
// .....
x := x + y;
z := 2 * x - y;
y := z - x;
// y > 0
```

$\quad \lbrace \space x > 0 \space \rbrace$  
$\qquad \color{darkseagreen} (\space \text{prepare } x := x + y \space)$  
$\quad \lbrace \space (x + y) - y > 0 \space \rbrace$  
$\space \color{cornflowerblue} x := x + y;$  
$\quad \lbrace \space x - y > 0 \space \rbrace$  
$\qquad \color{darkseagreen} (\space \text{prepare } z := 2 * x - y \space)$  
$\quad \lbrace \space (2 * x - y) - x > 0 \space \rbrace$  
$\space \color{cornflowerblue} z := 2 * x - y;$  
$\quad \lbrace \space z - x > 0 \space \rbrace$  
$\qquad \color{darkseagreen} (\space \text{prepare } y := z - x \space)$  
$\space \color{cornflowerblue} y := z - x;$  
$\quad \lbrace \space y > 0 \space \rbrace$  

<br/>

---------------

$\Large{\color{darkkhaki}\text{Prob 1.6: }}\space{\Large\color{olive}\text{b}}$

```java
// x = A + B ∧ y = 2 * A - 3 * B
.....
// x = A ∧ y = B
```

$\quad \lbrace \space x = A + B \space \land \space y = 2 * A - 3 * B \space \rbrace$  
$\qquad \color{darkseagreen} (\space \text{prepare } y := y - 2 * x \space)$  
$\quad \lbrace \space x = A + B \space \land \space y - 2 * x = -5 * B \space \rbrace$  
$\space \color{cornflowerblue} y := y - 2 * x;$  
$\quad \lbrace \space x = A + B \space \land \space y = -5 * B \space \rbrace$  
$\qquad \color{darkseagreen} (\space \text{prepare } x := x + y/5 \space)$  
$\quad \lbrace \space x + y/5 = A \space \land \space y = -5 * B \space \rbrace$  
$\space \color{cornflowerblue} x := x + y/5;$  
$\quad \lbrace \space x = A \space \land \space y = -5 * B \space \rbrace$  
$\qquad \color{darkseagreen} (\space \text{prepare } y := -y/5 \space)$  
$\quad \lbrace \space x = A \space \land \space -y/5 = B \space \rbrace$  
$\space \color{cornflowerblue} y := -y/5;$  
$\quad \lbrace \space x = A \space \land \space y = B \space \rbrace$  

<br/>
