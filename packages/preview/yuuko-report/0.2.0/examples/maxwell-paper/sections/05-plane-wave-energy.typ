= 平面波与能量守恒

考虑角频率为 $omega$、波矢为 $bold(k)$ 的单色平面波：

$ cases(
  bold(E)(bold(r), t) = bold(E)_0 e^(i (bold(k) dot bold(r) - omega t)),
  bold(B)(bold(r), t) = bold(B)_0 e^(i (bold(k) dot bold(r) - omega t)),
) $

把平面波代入真空麦克斯韦方程，可得横向条件

$ bold(k) dot bold(E)_0 = 0,
  quad bold(k) dot bold(B)_0 = 0 $

以及电场、磁场和传播方向之间的关系

$ bold(k) times bold(E)_0 = omega bold(B)_0,
  quad bold(B)_0 = (1 / omega) bold(k) times bold(E)_0 $

因此 $bold(E)$、$bold(B)$ 与传播方向两两正交，并满足
$abs(bold(E)) = c abs(bold(B))$。

电磁场的能量密度和能流密度分别定义为

$ u = 1 / 2 (epsilon_0 abs(bold(E))^2
  + abs(bold(B))^2 / mu_0),
  quad bold(S) = 1 / mu_0 bold(E) times bold(B) $

结合麦克斯韦方程和矢量恒等式，可以得到坡印廷定理

$ (partial u) / (partial t) + nabla dot bold(S)
  = - bold(J) dot bold(E) $ <eq:poynting>

等式左侧分别表示单位体积内场能的变化率和净能流出率，右侧表示电磁场对物质
所做的功率密度。
