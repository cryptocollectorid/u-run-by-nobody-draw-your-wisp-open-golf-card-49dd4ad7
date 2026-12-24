var s=trim(read_line()?)
let n=parse_int(trim(read_line()?))?
var i=0
while i<n {
print(s)
var t=""
var j=0
while j<len(s) {
var k=j
while k<len(s) and s[k]==s[j] {k=k+1}
t=t+"{k-j}"+s[j]
j=k
}
s=t
i=i+1
}
