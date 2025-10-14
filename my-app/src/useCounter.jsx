import { useState } from 'react';

// 自定义Hook: useCounter
// 接收一个初始值，默认为0
export const useCounter = (initialValue = 0) => {
  // 使用React的useState来管理计数器状态
  const [count, setCount] = useState(initialValue);

  // 定义修改状态的函数
  const increment = () => setCount(count + 1);
  const decrement = () => setCount(count - 1);
  const reset = () => setCount(initialValue);

  // 返回状态和操作函数，供组件调用
  return { count, increment, decrement, reset };
};