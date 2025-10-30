
import { useEffect, useMemo, useState } from 'react';

function App() {
  const [merchants, setMerchants] = useState([]);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');

  const [query, setQuery] = useState('');

  const [modal, setModal] = useState({ type: null, merchant: null });
  const [form, setForm] = useState({ name: '', email: '' });

  const [toast, setToast] = useState('');

  const baseUrl = import.meta.env.VITE_BACKEND_URL || 'http://localhost:3001';

  function showToast(message) {
    setToast(message);
    window.clearTimeout(showToast._t);
    showToast._t = window.setTimeout(() => setToast(''), 2500);
  }

  async function fetchMerchants() {
    try {
      setLoading(true);
      setError('');
      const res = await fetch(`${baseUrl}`);
      if (!res.ok) throw new Error('Failed to load merchants');
      const data = await res.json();
      setMerchants(Array.isArray(data) ? data : []);
    } catch (err) {
      setError(err?.message || 'Something went wrong');
    } finally {
      setLoading(false);
    }
  }

  useEffect(() => {
    fetchMerchants();
  }, []);

  function openCreate() {
    setForm({ name: '', email: '' });
    setModal({ type: 'create', merchant: null });
  }

  function openUpdate(merchant) {
    setForm({ name: merchant?.name || '', email: merchant?.email || '' });
    setModal({ type: 'update', merchant });
  }

  function openDelete(merchant) {
    setModal({ type: 'delete', merchant });
  }

  function closeModal() {
    setModal({ type: null, merchant: null });
  }

  async function submitCreate(e) {
    e?.preventDefault?.();
    try {
      const res = await fetch(`${baseUrl}/merchants`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ name: form.name, email: form.email }),
      });
      const text = await res.text();
      if (!res.ok) throw new Error(text || 'Create failed');
      showToast('Merchant created');
      closeModal();
      fetchMerchants();
    } catch (err) {
      showToast(err?.message || 'Create failed');
    }
  }

  async function submitUpdate(e) {
    e?.preventDefault?.();
    const id = modal?.merchant?.id;
    if (!id) return;
    try {
      const res = await fetch(`${baseUrl}/merchants/${id}`, {
        method: 'PUT',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ name: form.name, email: form.email }),
      });
      const text = await res.text();
      if (!res.ok) throw new Error(text || 'Update failed');
      showToast('Merchant updated');
      closeModal();
      fetchMerchants();
    } catch (err) {
      showToast(err?.message || 'Update failed');
    }
  }

  async function confirmDelete() {
    const id = modal?.merchant?.id;
    if (!id) return;
    try {
      const res = await fetch(`${baseUrl}/merchants/${id}`, {
        method: 'DELETE',
      });
      const text = await res.text();
      if (!res.ok) throw new Error(text || 'Delete failed');
      showToast('Merchant deleted');
      closeModal();
      fetchMerchants();
    } catch (err) {
      showToast(err?.message || 'Delete failed');
    }
  }

  const filtered = useMemo(() => {
    const q = query.trim().toLowerCase();
    if (!q) return merchants;
    return merchants.filter((m) =>
      [m.name, m.email].some((v) => String(v || '').toLowerCase().includes(q))
    );
  }, [merchants, query]);

  return (
    <div className="app-root">
      <header className="app-header">
        <div className="brand">
          <span className="logo">🧾</span>
          <h1>Merchant Admin</h1>
        </div>
        <div className="header-actions">
          <div className="search">
            <input
              value={query}
              onChange={(e) => setQuery(e.target.value)}
              placeholder="Search merchants"
              aria-label="Search merchants"
            />
          </div>
          <button className="btn primary" onClick={openCreate}>Add merchant</button>
        </div>
      </header>

      <main className="content">
        {loading && (
          <div className="state info">Loading merchants…</div>
        )}
        {!loading && error && (
          <div className="state error">{error}</div>
        )}
        {!loading && !error && filtered.length === 0 && (
          <div className="state empty">No merchants found</div>
        )}

        {!loading && !error && filtered.length > 0 && (
          <section className="grid">
            {filtered.map((m) => (
              <article key={m.id} className="card">
                <div className="card-header">
                  <h3 className="name">{m.name}</h3>
                  <span className="id">#{m.id}</span>
                </div>
                <p className="email">{m.email}</p>
                <div className="card-actions">
                  <button className="btn ghost" onClick={() => openUpdate(m)}>Edit</button>
                  <button className="btn danger" onClick={() => openDelete(m)}>Delete</button>
                </div>
              </article>
            ))}
          </section>
        )}
      </main>

      {!!modal.type && (
        <div className="modal-overlay" onClick={closeModal}>
          <div className="modal" onClick={(e) => e.stopPropagation()}>
            {modal.type === 'create' && (
              <>
                <h2>Add merchant</h2>
                <form onSubmit={submitCreate} className="form">
                  <label>
                    <span>Name</span>
                    <input
                      autoFocus
                      required
                      value={form.name}
                      onChange={(e) => setForm((f) => ({ ...f, name: e.target.value }))}
                      placeholder="Acme Inc"
                    />
                  </label>
                  <label>
                    <span>Email</span>
                    <input
                      required
                      type="email"
                      value={form.email}
                      onChange={(e) => setForm((f) => ({ ...f, email: e.target.value }))}
                      placeholder="billing@acme.com"
                    />
                  </label>
                  <div className="modal-actions">
                    <button type="button" className="btn ghost" onClick={closeModal}>Cancel</button>
                    <button type="submit" className="btn primary">Create</button>
                  </div>
                </form>
              </>
            )}

            {modal.type === 'update' && (
              <>
                <h2>Edit merchant</h2>
                <form onSubmit={submitUpdate} className="form">
                  <label>
                    <span>Name</span>
                    <input
                      autoFocus
                      required
                      value={form.name}
                      onChange={(e) => setForm((f) => ({ ...f, name: e.target.value }))}
                    />
                  </label>
                  <label>
                    <span>Email</span>
                    <input
                      required
                      type="email"
                      value={form.email}
                      onChange={(e) => setForm((f) => ({ ...f, email: e.target.value }))}
                    />
                  </label>
                  <div className="modal-actions">
                    <button type="button" className="btn ghost" onClick={closeModal}>Cancel</button>
                    <button type="submit" className="btn primary">Save</button>
                  </div>
                </form>
              </>
            )}

            {modal.type === 'delete' && (
              <>
                <h2>Delete merchant</h2>
                <p>Are you sure you want to delete <strong>{modal?.merchant?.name}</strong>?</p>
                <div className="modal-actions">
                  <button className="btn ghost" onClick={closeModal}>Cancel</button>
                  <button className="btn danger" onClick={confirmDelete}>Delete</button>
                </div>
              </>
            )}
          </div>
        </div>
      )}

      {!!toast && <div className="toast">{toast}</div>}

      <footer className="app-footer">
        <span>© {new Date().getFullYear()} Merchant Admin</span>
      </footer>
    </div>
  );
}

export default App;
