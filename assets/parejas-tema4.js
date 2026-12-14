(() => {
  const panel = document.querySelector('[data-pairs-demo]');
  if (!panel) return;

  const steps = panel.querySelectorAll('button');
  const limit = panel.querySelector('select');
  const cells = panel.querySelectorAll('.pairs-matrix span:not(:first-child)');
  const products = [
    { name: 'rosca', maker: 1, price: 2 },
    { name: 'libreta', maker: 2, price: 2 },
    { name: 'pescadilla', maker: 3, price: 5 }
  ];
  const makers = ['panadero', 'librero', 'pescadero'];

  function show(step) {
    steps.forEach((button, i) => button.setAttribute('aria-pressed', String(i === step)));
    const result = [];
    cells.forEach((cell, i) => {
      const row = Math.floor(i / products.length);
      const product = products[i % products.length];
      const matches = (step === 0 || product.maker === row + 1)
        && (step < 2 || product.price > Number(limit.value));
      cell.textContent = matches ? '✓' : '–';
      cell.classList.toggle('kept', matches);
      const pair = makers[row] + ' · ' + product.name;
      cell.setAttribute('aria-label', pair + (matches ? ': incluida' : ': descartada'));
      if (matches) result.push(pair);
    });
    const count = result.length === 1 ? '1 pareja' : result.length + ' parejas';
    const reason = step === 0 ? 'Cada fabricante se combina con cada producto.'
      : step === 1 ? 'Cada producto queda con su fabricante.'
      : 'Se exige precio > ' + limit.value + '.';
    panel.querySelector('[role=status]').textContent = count + '. ' + reason
      + (step === 2 && result.length ? ' ' + result.join('; ') + '.' : '');
  }

  steps.forEach((button, i) => button.addEventListener('click', () => show(i)));
  limit.addEventListener('change', () => show(2));
  show(0);
})();
