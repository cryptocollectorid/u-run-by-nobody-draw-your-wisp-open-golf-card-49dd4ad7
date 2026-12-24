let m={I:1,V:5,X:10,L:50,C:100,D:500,M:1000}
var t=0
while true {
let l=read_line() catch _ {break}
let s=trim(l)
for i,c in s {
let v=m[c]
if i+1<len(s) and m[s[i+1]]>v {t=t-v} else {t=t+v}
}
}
let vals=[1000,900,500,400,100,90,50,40,10,9,5,4,1]
let syms=["M","CM","D","CD","C","XC","L","XL","X","IX","V","IV","I"]
var o=""
for i,v in vals {
while t>=v {o=o+syms[i]
t=t-v}
}
print(o)
