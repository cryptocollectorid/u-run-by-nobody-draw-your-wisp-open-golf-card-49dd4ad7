while true {
let l=read_line() catch _ {break}
if trim(l)!="" {
let n=parse_int(trim(l))?
var x=n
var parts=[]
var d=2
while d*d<=x {
if x%d==0 {
var c=0
while x%d==0 {x=x/d
c=c+1}
if c>1 {parts=push(parts,"{d}^{c}")} else {parts=push(parts,str(d))}
}
d=d+1
}
if x>1 {parts=push(parts,str(x))}
if len(parts)==0 {parts=push(parts,"1")}
let j=join(parts," * ")
print("{n} = {j}")
}
}
