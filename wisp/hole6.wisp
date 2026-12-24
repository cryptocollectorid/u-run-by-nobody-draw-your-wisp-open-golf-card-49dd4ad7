let n=parse_int(trim(read_line()?))?
var g=[]
for i in range(n) {
var r=[]
for j in range(n) {r=push(r,0)}
g=push(g,r)
}
let dx=[1,0,-1,0]
let dy=[0,1,0,-1]
var x=0
var y=0
var d=0
for v in range(1,n*n+1) {
g=put(g,y,put(g[y],x,v))
var nx=x+dx[d]
var ny=y+dy[d]
if nx<0 or ny<0 or nx>=n or ny>=n or g[ny][nx]!=0 {
d=(d+1)%4
nx=x+dx[d]
ny=y+dy[d]
}
x=nx
y=ny
}
let wd=len(str(n*n))
for row in g {
var parts=[]
for v in row {
var s=str(v)
while len(s)<wd {s=" "+s}
parts=push(parts,s)
}
print(join(parts," "))
}
