var m={}
while true {
let l=read_line() catch _ {break}
for c in lower(l) {
if c>="a" and c<="z" {
if has(m,c) {m=put(m,c,m[c]+1)} else {m=put(m,c,1)}
}
}
}
var k=0
for c in keys(m) {if m[c]>k {k=m[c]}}
while k>0 {
for c in "abcdefghijklmnopqrstuvwxyz" {
if has(m,c) and m[c]==k {print(c,k)}
}
k=k-1
}
