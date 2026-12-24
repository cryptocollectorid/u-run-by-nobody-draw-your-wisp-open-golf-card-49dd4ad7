var s=0
var b=0
while true {
let l=read_line() catch _ {break}
let n=parse_int(trim(l)) catch _ {b=b+1
continue}
s=s+n
}
print(s,b)
