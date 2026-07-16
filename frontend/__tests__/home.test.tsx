import React from 'react'
import { render, screen } from '@testing-library/react'
import Home from '../app/page'

describe('Home', () => {
  it('renders title', () => {
    render(<Home /> as unknown as React.ReactElement)
    expect(screen.getByText(/PIGGS Live Archive/i)).toBeTruthy()
  })
})
