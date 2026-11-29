({
  overlay: (o, w, h, t, P, burst, T) => {
    const rowH = h * 0.2 / 6;
    const names = ['mouth', 'blink', 'smile', 'roll', 'yaw', 'pitch'];
    const vals = [T.mouth, T.blink, T.smile, T.roll, T.yaw, T.pitch];
    o.save();
    o.shadowColor = '#000';
    o.shadowBlur = 4;
    o.textBaseline = 'middle';
    o.font = Math.round(rowH * 0.8) + 'px monospace';
    o.fillStyle = '#fff';
    for (let i = 0; i < 6; i++) {
      o.fillText(names[i] + '  ' + vals[i].toFixed(2), w * 0.29, (i + 0.5) * rowH);
    }
    o.font = 'bold ' + Math.round(h * 0.04) + 'px monospace';
    o.fillStyle = T.ok ? '#0f0' : '#f80';
    o.fillText(T.ok ? 'V2 TEST: tracking OK' : 'V2 TEST: no face tracked (turn on Eye tracking)', w * 0.02, h * 0.26);
    if (burst > 0.05) {
      o.globalAlpha = Math.min(1, burst);
      o.fillStyle = '#ff0';
      o.font = 'bold ' + Math.round(h * 0.12) + 'px monospace';
      o.fillText('BURST + SOUND OK', w * 0.1, h * 0.5);
    }
    o.restore();
  },
  sound: (S, P) => {
    S.beep(660, 0.08, 'square', 0.2);
    setTimeout(() => S.beep(880, 0.12, 'square', 0.2), 100);
  }
})
