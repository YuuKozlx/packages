= 真空中的电磁波

在无自由电荷、无传导电流的真空区域，有 $rho = 0$ 且 $bold(J) = 0$。
此时对法拉第定律两边取旋度：

$ nabla times (nabla times bold(E))
  = - (partial / partial t) (nabla times bold(B)) $

利用矢量恒等式

$ nabla times (nabla times bold(E))
  = nabla (nabla dot bold(E)) - nabla^2 bold(E) $

以及真空中的 $nabla dot bold(E) = 0$ 和
$nabla times bold(B) = mu_0 epsilon_0 partial_t bold(E)$，得到

$ nabla^2 bold(E)
  - mu_0 epsilon_0 (partial^2 bold(E)) / (partial t^2) = 0 $ <eq:e-wave>

对安培—麦克斯韦定律取旋度并采用同样步骤，可得磁场波动方程

$ nabla^2 bold(B)
  - mu_0 epsilon_0 (partial^2 bold(B)) / (partial t^2) = 0 $ <eq:b-wave>

与标准波动方程比较，电磁波在真空中的传播速度为

$ c = 1 / sqrt(mu_0 epsilon_0) $ <eq:light-speed>

这一结果把光学与电磁学联系起来：光可以被理解为在真空中传播的电磁扰动。
