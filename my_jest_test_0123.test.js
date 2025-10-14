import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders the name prop', () => {
    render(<MyComponent name="Alice" />);
    expect(screen.getByText(/Hello, Alice!/i)).toBeInTheDocument();
  });

  test('renders a list of items', () => {
    const items = ['Apple', 'Banana', 'Cherry'];
    render(<MyComponent name="Bob" items={items} />);
    items.forEach(item => {
      expect(screen.getByText(item)).toBeInTheDocument();
    });
  });

  test('renders an empty list if no items are passed', () => {
    render(<MyComponent name="Charlie" />);
    // Since the ul element exists but is empty, we check for its presence.
    expect(screen.getByRole('list')).toBeInTheDocument(); // Assuming the ul is the only list role
    // Optionally, check that no <li> elements exist
    expect(screen.queryByRole('listitem')).not.toBeInTheDocument();
  });
});