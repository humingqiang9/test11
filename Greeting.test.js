import { render, screen } from '@testing-library/react';
import Greeting from './Greeting';

describe('Greeting Component', () => {
  test('renders with default name', () => {
    render(<Greeting />);
    expect(screen.getByText(/Hello, World!/i)).toBeInTheDocument();
  });

  test('renders with custom name', () => {
    render(<Greeting name="Alice" />);
    expect(screen.getByText(/Hello, Alice!/i)).toBeInTheDocument();
  });
});