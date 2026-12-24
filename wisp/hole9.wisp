var g=[]
while true {
let l=read_line() catch _ {break}
if l!="" {g=push(g,l)}
}
var sx=0
var sy=0
var ex=0
var ey=0
var dist=[]
for y,row in g {
var r=[]
for x,c in row {
r=push(r,-1)
if c=="S" {sx=x
sy=y}
if c=="E" {ex=x
ey=y}
}
dist=push(dist,r)
}
dist=put(dist,sy,put(dist[sy],sx,0))
var q=[[sx,sy]]
var head=0
let dx=[1,-1,0,0]
let dy=[0,0,1,-1]
while head<len(q) {
let cur=q[head]
head=head+1
for d in range(4) {
let nx=cur[0]+dx[d]
let ny=cur[1]+dy[d]
if nx>=0 and ny>=0 and ny<len(g) and nx<len(g[ny]) and g[ny][nx]!="#" and dist[ny][nx]==-1 {
dist=put(dist,ny,put(dist[ny],nx,dist[cur[1]][cur[0]]+1))
q=push(q,[nx,ny])
}
}
}
if dist[ey][ex]>=0 {print(dist[ey][ex])} else {print("stuck")}
