import React from 'react';
import { render, screen } from '@testing-library/react';
import '@testing-library/jest-dom';
import MyComponent from './MyComponent'; // Adjust the import path as needed

describe('MyComponent', () => {
  test('renders a welcome message', () => {
    const message = 'Welcome to MyComponent!';
    render(<MyComponent message={message} />);
    const messageElement = screen.getByText(/welcome to mycomponent!/i);
    expect(messageElement).toBeInTheDocument();
  });

  test('matches the snapshot', () => {
    const { container } = render(<MyComponent message="Test Message" />);
    expect(container).toMatchSnapshot();
  });
});