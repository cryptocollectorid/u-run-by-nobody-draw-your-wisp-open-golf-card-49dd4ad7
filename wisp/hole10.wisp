var s=""
var i=0
fn expr() {
var v=term()
while i<len(s) and (s[i]=="+" or s[i]=="-") {
let op=s[i]
i=i+1
let r=term()
if op=="+" {v=v+r} else {v=v-r}
}
v
}
fn term() {
var v=factor()
while i<len(s) and (s[i]=="*" or s[i]=="/") {
let op=s[i]
i=i+1
let r=factor()
if op=="*" {v=v*r} else {v=v/r}
}
v
}
fn factor() {
if s[i]=="(" {
i=i+1
let v=expr()
i=i+1
v
} else if s[i]=="-" {
i=i+1
-factor()
} else {
var v=0
while i<len(s) and s[i]>="0" and s[i]<="9" {
v=v*10+parse_int(s[i])?
i=i+1
}
v
}
}
while true {
let l=read_line() catch _ {break}
if trim(l)!="" {
s=""
for c in trim(l) {if c!=" " {s=s+c}}
i=0
print(expr())
}
}
