let n=parse_int(trim(read_line()?))?
var d=[]
var w=[]
while true {
let l=read_line() catch _ {break}
if trim(l)!="" {
let p=split(trim(l)," ")
d=push(d,parse_int(p[0])?)
w=push(w,p[1])
}
}
for i in range(1,n+1) {
var o=""
for j,x in d {if i%x==0 {o=o+w[j]}}
if o=="" {print(i)} else {print(o)}
}
