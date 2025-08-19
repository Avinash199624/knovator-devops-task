import React from 'react'
import { createRoot } from 'react-dom/client'

function App() {
  const [backendMessage, setBackendMessage] = React.useState('')
  React.useEffect(() => {
    fetch('/api/hello')
      .then(r => r.json())
      .then(d => setBackendMessage(d.message))
      .catch(() => setBackendMessage('Backend not reachable yet'))
  }, [])
  return (
    <div style={{fontFamily:'sans-serif', padding:'2rem'}}>
      <h1>React App via Nginx</h1>
      <p>This is a minimal React app built with Vite.</p>
      <p><strong>Backend says:</strong> {backendMessage}</p>
      <p>Health check: <a href="/api/health">/api/health</a></p>
    </div>
  )
}

const root = createRoot(document.getElementById('root'))
root.render(<App />)
