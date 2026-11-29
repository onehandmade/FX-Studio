uniform float u_amount;
vec4 fx(vec2 uv) {
  vec4 c = texture2D(uTex, uv);
  float a = uRes.x / uRes.y;

  // 1) picture reacts to the face: brighter with open mouth, darker when blinking, warmer when smiling
  c.rgb *= 1. + uMouth * .6 * u_amount;
  c.rgb *= 1. - uBlink * .7 * u_amount;
  c.rgb += vec3(.15, .08, 0.) * uSmile * u_amount;

  // 2) cyan dots on the tracked eye centers
  if (length((uv - uEL) * vec2(a, 1.)) < .012 || length((uv - uER) * vec2(a, 1.)) < .012) c.rgb = vec3(0., 1., 1.);

  // 3) six live meters in the top-left corner: mouth, blink, smile, roll, yaw, pitch
  if (uv.x < .28 && uv.y < .2) {
    float rowF = uv.y / .2 * 6.;
    float row = floor(rowF);
    float inRow = fract(rowF);
    float v = 0.;
    if (row < .5) v = uMouth;
    else if (row < 1.5) v = uBlink;
    else if (row < 2.5) v = uSmile;
    else if (row < 3.5) v = .5 + uRoll / 1.2;
    else if (row < 4.5) v = .5 + uYaw * .5;
    else v = .5 + uPitch * .5;
    float x = uv.x / .28;
    c.rgb *= .35;
    if (inRow > .2 && inRow < .8) {
      if (x < clamp(v, 0., 1.)) c.rgb = hue(row / 6.);
      else c.rgb = vec3(.1);
      if (row > 2.5 && abs(x - .5) < .008) c.rgb = vec3(1.);
    }
  }
  return c;
}
