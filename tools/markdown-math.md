# Markdown的数学公式表达
## 行内与独行
1. 行内公式将公式插入到本行内，符号：`$公式内容$`，如： `$xyz$` => $xyz$
> github中行内公式的合法边界不是`$$`, 而是` $$` 或者 `$$`出现在一行的最顶格。后者比前者在前面多一个英文空格。
2. 独行公式将公式插入到新的一行内，并且居中，符号：`$$公式内容$$`，如：


$$
xyz
$$

## 上标、下标与组合
1. 上标符号： `^`，  如： `$x^4$` => $x^4$
2. 下标符号： `_ `， 如： `$x_1$` => $x_1$
3. 组合符号：`{}`， 如：

`$16_{8}{O2}_{+2}$` => $16_{8}{O2}_{+2}$

`$W_{12}^{(1)}$` => $W_{12}^{(1)}$

`$\lim_{x\to\infty}\frac{x}{y}$` => $\lim_{x\to\infty}\frac{x}{y}$

## 字体与格式
字体控制-将行内公式切换成显示样式，符号：\displaystyle，如：`$\displaystyle \sum_{x \to \infty}^{y \to 0} xy$` => $\displaystyle \sum_{x \to \infty}^{y \to 0} xy$  `慎用` 

字体控制-行内公式不使用\displaystyle, 如：`$\sum_{x \to \infty}^{y \to 0} xy$` => $\sum_{x \to \infty}^{y \to 0} xy$  `正常` 

字体控制-独行公式默认为显示样式，如： `正常` 

$$
\sum_{x \to \infty}^{y \to 0} xy
$$

> 可见行内公式使用`\displaystyle` 会拉高行高，文字排版会变松，不要滥用；

## 占位符
1. 两个quad空格，符号：`\qquad`，如： `$x\qquad y$` => $x\qquad y$
2. 一个quad空格，符号：`\quad`，如： `$x\quad y$` => $x\quad y$ 
3. 大空格，符号：`\`，如：`$x\ y$` => $x\ y$ 
4. 中空格，符号：`\:`，如： `$x\: y$` => $x\: y$
5. 小空格，符合：`\,`，如：`$x\, y$` => $x\, y$
6. 没有空格，如`$xy$` => $xy$
7. 紧贴，符号：`\!`，如：`$x\! y$` => $x\! y$

## 定界符与组合
1. 括号，符号：` () \big( \big) \Big( \Big) \bigg( \bigg) \Bigg( \Bigg)`，如：`$()\big( \big) \Big( \Big) \bigg( \bigg) \Bigg( \Bigg)$` => $()\big( \big) \Big( \Big) \bigg( \bigg) \Bigg( \Bigg)$
2. 中括号，符号：` []`，如：`$[x+y]$` => $[x+y]$ 
3. 大括号，符号：` {}`，如：`${x+y}$` => ${x+y}$
4. 自适应，符号：`\left左括号符 \right右括号符`，如：

`$\left( x \right)$` => $\left( x \right)$

`$\left( xyz \right)$` => $\left( xyz \right)$

`$\left( \sum_{i=1}^n x_i \right)$` => $\left( \sum_{i=1}^n x_i \right)$

`$\left[ \frac{a}{b} \right]$` => $\left[ \frac{a}{b} \right]$


`$\left\{ f(x) \right\}$` => $\left\{ f(x) \right\}$

`$\left. \frac{\partial L}{\partial x} \right|_{x=0}$` => $\left. \frac{\partial L}{\partial x} \right|_{x=0}$

5. 组合公式，符号：`{上位公式 \choose 下位公式}`，如：`${n+1 \choose k} = {n \choose k} + {n \choose k-1}$` => ${n+1 \choose k} = {n \choose k} + {n \choose k-1}$
6. 组合公式，符号：`{上位公式 \atop 下位公式}`，如：`${k_0,k_1,...>0 \atop k_0+k_1+...=n}$` => ${k_0,k_1,...>0 \atop k_0+k_1+...=n}$

> `括号符号用来界定左右，组合公式用在界定上下`



## 四则运算

1. 加法运算，符号：`+`，如：`$x+y=z$` => $x+y=z$
2. 减法运算，符号：`-`，如：`$x−y=z$` => $x−y=z$
3. 加减运算，符号：`\pm`，如：`$x \pm y=z$` => $x \pm y=z$
4. 减甲运算，符号：`\mp`，如：`$x \mp y=z$` => $x \mp y=z$
5. 乘法运算，符号：`\times`，如：`$x \times y=z$` => $x \times y=z$
6. 点乘运算，符号：`\cdot`，如：`$x \cdot y=z$` => $x \cdot y=z$
7. 星乘运算，符号：`\ast`，如：`$x \ast y=z$` => $x \ast y=z$
8. 除法运算，符号：`\div`，如：`$x \div y=z$` => $x \div y=z$
9. 斜法运算，符号：`/`，如：`$x/y=z$` => $x/y=z$
10. 分式表示，符号：`\frac{分子}{分母}`，如：`$\frac{x+y}{y+z}$` => $\frac{x+y}{y+z}$
11. 分式表示，符号：`{分子} \over {分母}`，如：`${x+y} \over {y+z}$` => ${x+y} \over {y+z}$
12. 绝对值表示，符号：`||`，如：`$|x+y|$` => $|x+y|$


## 高级运算

1. 平均数运算，符号：`\overline{算式}`，如：`$\overline{xyz}$` => $\overline{xyz}$
2. 开二次方运算，符号：`\sqrt{算式}`，如：`$\sqrt{x}$` => $\sqrt{x}$
3. 开方运算，符号：`\sqrt[开方数]{被开方数}`，如：`$\sqrt[3]{x+y}$` => $\sqrt[3]{x+y}$
4. 对数运算，符号：`\log`，如：`$\log{x}$` => $\log{x}$
5. 极限运算，符号：`\lim \to \infty \substack`，如：

`$\lim_{x \to \infty} \frac{1}{x}=0$` => $\lim_{x \to \infty} \frac{1}{x}=0$

`$\lim_{ \substack{y \to 0\\x \to\infty}} xy$` => $\lim_{ \substack{y \to 0\\x \to\infty}} xy$

6. 极限运算，符号：`\displaystyle \lim \to \infty \substack`，如：

`$\displaystyle \lim_{x \to 0} f(x)$` => $\displaystyle \lim_{x \to 0} f(x)$

`$\displaystyle \lim_{x \to 0^+} f(x) = \infty$` => $\displaystyle \lim_{x \to 0^+} f(x) = \infty$

`$\displaystyle \lim_{y \to 0,x \to \infty} xy$` => $\displaystyle \lim_{y \to 0,x \to \infty} xy$

7. 求和运算，符号：`\sum \substack`，如：`$\sum{\substack{x \to \infty\\y\to 0}} xy$` => $\sum{\substack{x \to \infty\\y\to 0}} xy$
8. 求和运算，符号：`\displaystyle \sum`，如：`$\displaystyle  \sum_{x \to \infty}^{y\to 0} xy$` => $\displaystyle  \sum_{x \to \infty}^{y\to 0} xy$
9. 积分运算，符号：`\int \mathrm`，如：`$\int_{0}^{\infty}x\mathrm{d}x$` => $\int_{0}^{\infty}x\mathrm{d}x$
10. 积分运算，符号：`\displaystyle \int \mathrm`，如：`$\displaystyle \int_{0}^{\infty}x\mathrm{d}x$` => $\displaystyle \int_{0}^{\infty}x\mathrm{d}x$
11. 微分运算，符号：`\partial`，如：`$\frac{\partial x}{\partial y}$` => $\frac{\partial x}{\partial y}$
12. 矩阵表示，符号：`\begin{matrix} \end{matrix}`，如：`$\begin{matrix} 1 & 2 & 3 \\ 4 & 5 & 6\end{matrix}$` => 

$$
\begin{matrix}
1 & 2 & 3 \\
4 & 5 & 6
\end{matrix}
$$

13. 矩阵表示，符号：`\begin{bmatrix} \end{bmatrix}`，如：`$\begin{bmatrix} 1 & 2 & 3 \\ 4 & 5 & 6 \end{bmatrix}$` => 

$$
\begin{bmatrix}
1 & 2 & 3 \\
4 & 5 & 6
\end{bmatrix}
$$

14. 矩阵表示，符号：`\begin{Bmatrix} \end{Bmatrix}`，如：`$\begin{Bmatrix} 1 & 2 & 3 \\ 4 & 5 & 6 \end{Bmatrix}$` => 

$$
\begin{Bmatrix}
1 & 2 & 3 \\
4 & 5 & 6
\end{Bmatrix}
$$

15. 矩阵表示，符号：`\begin{pmatrix} \end{pmatrix}`，如：`$\begin{pmatrix} 1 & 2 & 3 \\ 4 & 5 & 6 \end{pmatrix}$` =>

$$
\begin{pmatrix}
1 & 2 & 3 \\
4 & 5 & 6 
\end{pmatrix}
$$

16. 矩阵表示，符号：`\begin{vmatrix} \end{vmatrix}`，如：`$\begin{vmatrix} 1 & 2 & 3 \\ 4 & 5 & 6 \end{vmatrix}$` =>

$$
\begin{vmatrix}
1 & 2 & 3 \\
4 & 5 & 6
\end{vmatrix}
$$
> 目前来看，github行内不支持矩阵公式的渲染。
 

## 逻辑运算
1. 等于运算，符号：`=`，如：`$x+y=z$` => $x+y=z$
2. 大于运算，符号：`>`，如：`$x+y>z$` => $x+y>z$
3. 小于运算，符号：`<`，如：`$x+y<z$` => $x+y<z$
4. 大于等于运算，符号：`\geq`，如：`$x+y \geq z$` => $x+y \geq z$
5. 小于等于运算，符号：`\leq`，如：`$x+y \leq z$` => $x+y \leq z$
6. 不等于运算，符号：`\neq`，如：`$x+y \neq z$` => $x+y \neq z$
7. 不大于等于运算，符号：`\ngeq`，如：`$x+y \ngeq z$` => $x+y \ngeq z$
8. 不大于等于运算，符号：`\not\geq`，如：`$x+y \not\geq z$` => $x+y \not\geq z$
9. 不小于等于运算，符号：`\nleq`，如：`$x+y \nleq z$` => $x+y \nleq z$
10. 不小于等于运算，符号：`\not\leq`，如：`$x+y\not\leq z$` => $x+y\not\leq z$
11. 约等于运算，符号：`\approx`，如：`$x+y\approx z$` => $x+y\approx z$
12. 恒定等于运算，符号：`\equiv`，如：`$x+y \equiv z$` => $x+y \equiv z$


## 集合运算

1. 属于运算，符号：`\in`，如：`$x \in y$` => $x \in y$
2. 不属于运算，符号：`\notin`，如：`$x\notin y$` => $x\notin y$
3. 不属于运算，符号：`\not\in`，如：`$x\not\in y$` => $x\not\in y$
4. 子集运算，符号：`\subset`，如：`$x\subset y$` => $x\subset y$
5. 子集运算，符号：`\supset`，如：`$x\supset y$` => $x\supset y$
6. 真子集运算，符号：`\subseteq`，如：`$x\subseteq y$` => $x\subseteq y$
7. 非真子集运算，符号：`\subsetneq`，如：`$x\subsetneq y$` => $x\subsetneq y$
8. 真子集运算，符号：`\supseteq`，如：`$x\supseteq y$` => $x\supseteq y$
9. 非真子集运算，符号：`\supsetneq`，如：`$x\supsetneq y$` => $x\supsetneq y$
10. 非子集运算，符号：`\not\subset`，如：`$x\not\subset y$` => $x\not\subset y$
11. 非子集运算，符号：`\not\supset`，如：`$x\not\supset y$` => $x\not\supset y$
12. 并集运算，符号：`\cup`，如：`$x\cup y$` => $x\cup y$
13. 交集运算，符号：`\cap`，如：`$x\cap y$` => $x\cap y$
14. 差集运算，符号：`\setminus`，如：`$x\setminus y$` => $x\setminus y$
15. 同或运算，符号：`\bigodot`，如：`$x\bigodot y$` => $x\bigodot y$
16. 同与运算，符号：`\bigotimes`，如：`$x\bigotimes y$` => $x\bigotimes y$
17. 实数集合，符号：`\mathbb{R}`，如：`$\mathbb{R}$` => $\mathbb{R}$
18. 自然数集合，符号：`\mathbb{Z}`，如：`$\mathbb{Z}$` => $\mathbb{Z}$
19. 空集，符号：`\emptyset`，如：'$\emptyset$' => $\emptyset$





## 数学符号






## 希腊字母

