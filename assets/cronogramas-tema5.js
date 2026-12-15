// Una columna equivale a un despacho del SO: 10 ms en el ejercicio 1, 5 en el 4.
(() => {
  const cases = {
    examen1: {
      unit: 10, policies: ['SPN', 'Round Robin'],
      jobs: [['A',0,30], ['B',0,20], ['C',0,10], ['D',0,40]]
    },
    examen4: {
      unit: 5, policies: ['FCFS', 'Prioridades', 'SPN'],
      jobs: [['PA',0,25,3], ['PB',10,20,4], ['PC',15,15,2], ['PD',40,30,1]]
    }
  };

  function schedule({ jobs, unit }, policy) {
    const pending = jobs.map(([id, arrival, left, priority]) => ({ id, arrival, left, priority }));
    const ready = [], history = [], ends = {};
    let t = 0;
    function arrive() {
      while (pending.length && pending[0].arrival <= t) ready.push(pending.shift());
    }
    function record(who, note) {
      history.push({ t, who, note, ends: { ...ends }, queue: ready.map(j => j.id) });
    }
    arrive();
    record('', '¿Qué proceso elegirá el planificador?');
    // En los dos enunciados siempre hay trabajo hasta el último turno.
    while (ready.length) {
      if (policy === 'SPN') ready.sort((a,b) => a.left - b.left);
      if (policy === 'Prioridades') ready.sort((a,b) => a.priority - b.priority);
      const job = ready.shift();
      const reason = policy === 'SPN' ? 'menor ráfaga' :
        policy === 'Prioridades' ? 'prioridad ' + job.priority : 'primero de la cola';
      t += unit;
      arrive();
      record('SO', 'El SO prepara a ' + job.id + ' (' + reason + ').');
      const duration = policy === 'Round Robin' ? Math.min(job.left, unit) : job.left;
      for (let elapsed = unit; elapsed <= duration; elapsed += unit) {
        t += unit;
        job.left -= unit;
        arrive();
        let note = job.id + ' sigue en la CPU. Le quedan ' + job.left + ' ms.';
        if (!job.left) {
          ends[job.id] = t;
          note = job.id + ' termina en ' + t + ' ms.';
        } else if (elapsed === duration) {
          ready.push(job);
          note = job.id + ' agota el turno. Regresa al final de la cola con ' + job.left + ' ms pendientes.';
        }
        record(job.id, note);
      }
    }
    return history;
  }

  document.querySelectorAll('[data-cpu-lab]').forEach(lab => {
    const data = cases[lab.closest('[id^="examen"]').id];
    const { jobs, unit, policies } = data;
    const target = jobs[1];
    const rows = [...jobs.map(j => j[0]), 'SO'];
    const policy = lab.querySelector('select');
    const plot = lab.querySelector('.cpu-plot');
    const range = lab.querySelector('input');
    const report = lab.querySelector('.cpu-report');
    const action = name => lab.querySelector('[data-action="' + name + '"]');
    policies.forEach(name => policy.add(new Option(name, name)));
    action('cut').hidden = unit !== 10;
    let history;
    function draw(step) {
      const { who, t, ends, queue, note } = history[step];
      const count = history.length - 1;
      range.value = step;
      range.setAttribute('aria-valuetext', t + ' ms');
      lab.querySelector('output').textContent = t + ' ms';
      plot.replaceChildren();
      plot.style.setProperty('--slots', count);
      function cell(cls, value = '') {
        const node = document.createElement('span');
        node.className = cls;
        node.textContent = value;
        plot.append(node);
        return node;
      }
      const desc = [];
      rows.forEach(row => {
        cell('cpu-label', row);
        for (let i=1; i<=count; i++) {
          const time = i * unit;
          const filled = i <= step && history[i].who === row;
          const done = ends[row] && time > ends[row];
          const cls = filled ? (row === 'SO' ? 'system' : 'active') : done ? 'done' : '';
          const node = cell('cpu-slot ' + cls + (i === step ? ' edge' : ''));
          if (filled) node.title = row + ': ' + (time-unit) + '–' + time + ' ms';
        }
      });
      cell('cpu-label','ms');
      for (let i=1; i<=count; i++) {
        if (i<=step) desc.push(history[i].who);
        cell('cpu-tick', (i % 4 === 0 && count - i >= 3) || i === count ? i*unit : '');
      }
      plot.setAttribute('aria-label', 'Tramos de ' + unit + ' ms desde 0: ' + (desc.join(', ') || 'sin empezar'));
      lab.querySelector('.cpu-ends').textContent = 'Fin (ms): ' + jobs.map(([id]) => id + ' ' + (ends[id] || '—')).join(' · ');
      const arrivals = jobs.filter(j => j[1] === t).map(j => j[0]);
      const intro = who ? (t-unit) + '–' + t + ' ms · ' : '';
      const lines = [intro + note];
      if (arrivals.length) lines.push('Llegada: ' + arrivals.join(', ') + '.');
      lines.push((policy.value === 'Round Robin' ? 'Cola: ' : 'En espera: ') + (queue.join(policy.value === 'Round Robin' ? ' → ' : ', ') || 'nadie') + '. Finalizados: ' + Object.keys(ends).length + '.');
      if (ends[target[0]]) {
        const [id, start, cpu] = target;
        const ratio = ((ends[id]-start)/cpu).toLocaleString('es-ES');
        lines.push('R de ' + id + ' = (' + ends[id] + ' − ' + start + ') / ' + cpu + ' = ' + ratio + '.');
      }
      report.textContent = lines.join('\n');
      action('start').disabled = action('back').disabled = step === 0;
      action('end').disabled = action('next').disabled = step === count;
    }
    function choose() {
      history = schedule(data, policy.value);
      range.max = history.length-1;
      draw(0);
    }
    policy.addEventListener('change', choose);
    range.addEventListener('input', () => draw(+range.value));
    action('start').onclick = () => draw(0);
    action('end').onclick = () => draw(+range.max);
    action('next').onclick = () => draw(+range.value+1);
    action('back').onclick = () => draw(+range.value-1);
    action('cut').onclick = () => draw(70/unit);
    choose();
    lab.hidden = false;
  });
})();
