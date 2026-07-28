#import "../components.typ": definition

= 麦克斯韦方程组

在局域微分形式下，麦克斯韦方程组可以写成

$ cases(
  nabla dot bold(E) = rho / epsilon_0,
  nabla dot bold(B) = 0,
  nabla times bold(E) = - (partial bold(B)) / (partial t),
  nabla times bold(B) = mu_0 bold(J) + mu_0 epsilon_0 (partial bold(E)) / (partial t),
) $ <eq:maxwell>

#definition([高斯定律])[
  电荷是电场散度的源；闭合曲面上的电通量由曲面内部的总电荷决定。
]

#definition([磁场无源性])[
  磁感应强度的散度恒为零，意味着经典电磁学中不存在孤立磁单极子。
]

#definition([法拉第定律])[
  随时间变化的磁场产生旋涡电场。
]

#definition([安培—麦克斯韦定律])[
  电流和随时间变化的电场都可以产生旋涡磁场，其中
  $mu_0 epsilon_0 partial_t bold(E)$ 即位移电流贡献。
]
