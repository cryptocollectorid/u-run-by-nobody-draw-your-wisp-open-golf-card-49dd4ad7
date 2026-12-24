let gens=parse_int(trim(read_line()?))?
var g=[]
while true {
let l=read_line() catch _ {break}
if l!="" {g=push(g,l)}
}
var step=0
while step<gens {
var ng=[]
for y,row in g {
var nr=""
for x,c in row {
var cnt=0
for yy in range(y-1,y+2) {
for xx in range(x-1,x+2) {
if yy>=0 and yy<len(g) and xx>=0 and xx<len(row) and not (xx==x and yy==y) and g[yy][xx]=="#" {cnt=cnt+1}
}
}
if cnt==3 or (c=="#" and cnt==2) {nr=nr+"#"} else {nr=nr+"."}
}
ng=push(ng,nr)
}
g=ng
step=step+1
}
for row in g {print(row)}
