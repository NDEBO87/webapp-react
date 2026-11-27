import { useState } from 'react'

const BUILD = import.meta.env.VITE_BUILD_NUMBER || 'dev'
const CHAINE = ['GitHub', 'Jenkins', 'Docker', 'Kubernetes', 'Prometheus', 'Grafana']

export default function App() {
  const [clics, setClics] = useState(0)
  return (
    <main className="page">
      <h1>Projet DevOps &amp; Observabilité</h1>
      <p>Page React de David déployée automatiquement par une chaîne CI/CD</p>
      <div className="chaine">
        {CHAINE.map((outil, i) => (
          <span key={outil}>
            <b>{outil}</b>{i < CHAINE.length - 1 && ' → '}
          </span>
        ))}
      </div>
      <p className="build">Version déployée : build #{BUILD}</p>
      <button onClick={() => setClics(clics + 1)}>Clics : {clics}</button>
    </main>
  )
}
