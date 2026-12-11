// Share deck builder (pptxgenjs). Usage: node build.js (needs pptxgenjs and the pptx skill's apply_theme.js; hour shares embedded from exports/15_descriptive_more.txt H2). Every figure is in results.md; sources in each slide's notes.
const pptxgen = require('pptxgenjs');
const { applyTheme } = require('/root/.claude/skills/synced/35818051-040a-4789-81c8-5c3504b14808_2f26163b-3e9e-4415-abbc-9729c6feb4e3/pptx/scripts/apply_theme.js');
// Weekday shares by start hour, 2025 (% of each label's weekday trips), from exports/15_descriptive_more.txt H2
const H = {"casual": [1.38, 0.79, 0.52, 0.3, 0.33, 0.69, 1.7, 3.21, 4.27, 3.37, 3.46, 4.48, 5.46, 5.6, 5.97, 7.11, 9.15, 11.0, 9.41, 6.95, 4.96, 4.17, 3.34, 2.4], "member": [0.56, 0.31, 0.17, 0.13, 0.22, 1.11, 3.36, 6.75, 8.36, 4.58, 3.28, 3.89, 4.63, 4.46, 4.55, 6.35, 9.95, 11.87, 8.85, 5.98, 4.07, 3.13, 2.17, 1.28]};

const THEME = {
  name: 'Cyclistic Share', headFontFace: 'Cambria', bodyFontFace: 'Calibri',
  colors: { dk1: '14213D', lt1: 'FFFFFF', dk2: '4A5568', lt2: 'F1F4F8',
    accent1: '257DE0', accent2: 'F47230', accent3: '0B4E9B', accent4: '9AA5B1',
    accent5: '1B6E3A', accent6: 'B3261E', hlink: '257DE0', folHlink: '0B4E9B' }
};
const HEX = { ink: '14213D', soft: '4A5568', grid: 'E3E8EE', cas: '257DE0', mem: 'F47230', dark: '0B4E9B', grey: '9AA5B1', tint: 'F1F4F8' };
const pres = new pptxgen();
pres.layout = 'LAYOUT_WIDE'; // 13.33 x 7.5
pres.theme = { headFontFace: THEME.headFontFace, bodyFontFace: THEME.bodyFontFace };
pres.title = 'Converting casual riders: who, when, where';
pres.author = 'Analyst team (Claude), simulated case study';
const C = pres.SchemeColor;
const FOOT = 'Simulated case study. Data: Divvy trip data, provided by Lyft Bikes and Scooters, LLC under the Divvy Data License Agreement; data owner City of Chicago. Trips, not riders.';

pres.defineSlideMaster({
  title: 'DARK', background: { color: HEX.ink },
  objects: [
    { placeholder: { options: { name: 'title', type: 'title', x: 0.7, y: 1.6, w: 11.9, h: 2.2, fontSize: 40, bold: true, color: C.background1, valign: 'top', align: 'left' }, text: '' } },
    { placeholder: { options: { name: 'body', type: 'body', x: 0.7, y: 4.0, w: 11.9, h: 2.0, fontSize: 18, color: 'CADCFC', valign: 'top' }, text: '' } },
    { text: { text: FOOT, options: { x: 0.7, y: 6.85, w: 11.9, h: 0.4, fontSize: 10, color: 'CADCFC' } } },
  ],
});
pres.defineSlideMaster({
  title: 'CONTENT', background: { color: 'FFFFFF' },
  objects: [
    { placeholder: { options: { name: 'title', type: 'title', x: 0.6, y: 0.35, w: 12.1, h: 0.9, fontSize: 30, bold: true, color: C.text1, valign: 'top' }, text: '' } },
    { text: { text: FOOT, options: { x: 0.6, y: 6.95, w: 11.0, h: 0.35, fontSize: 10, color: C.text2 } } },
  ],
  slideNumber: { x: 12.2, y: 6.95, w: 0.6, h: 0.35, fontSize: 10, color: HEX.soft, align: 'right' },
});

const sub = (s, text, y = 1.2) => s.addText(text, { x: 0.6, y, w: 12.1, h: 0.5, fontSize: 16, color: C.text2, isTextBox: true, margin: 0, objectName: 'subtitle' });
const card = (s, x, y, w, h, name) => s.addShape(pres.shapes.ROUNDED_RECTANGLE, { x, y, w, h, fill: { color: C.background2 }, line: { color: C.background2 }, rectRadius: 0.12, objectName: name });
const axis = { catAxisLabelColor: HEX.soft, valAxisLabelColor: HEX.soft, catAxisLabelFontFace: '+mn-lt', valAxisLabelFontFace: '+mn-lt', dataLabelFontFace: '+mn-lt', legendFontFace: '+mn-lt', titleFontFace: '+mn-lt', catAxisLabelFontSize: 12, valAxisLabelFontSize: 12, dataLabelFontSize: 12, valGridLine: { color: HEX.grid, size: 0.75 }, catGridLine: { style: 'none' }, dataLabelColor: HEX.ink };

// ---------- 1. Title ----------
pres.addSection({ title: 'Recommendation' });
let s = pres.addSlide({ masterName: 'DARK', sectionTitle: 'Recommendation' });
s.addText('4 in 10 casual trips already look like member trips', { placeholder: 'title' });
s.addText([
  { text: 'Target those riders first, in a summer test at two kinds of busy corner, and measure who buys a membership.', options: { breakLine: true } },
  { text: 'For Lily Moreno, Director of Marketing · Cyclistic marketing analytics team · December 2026', options: { fontSize: 14, color: 'FFFFFF' } },
], { placeholder: 'body' });
s.addNotes('Headline from the accepted results: everyday-style trips are 43.74% of 2025 casual trips (837,991 of 1,915,675); 2024 42.73%. Source: Who query W1. "4 in 10" rounds 43.74%.');

// ---------- 2. The recommendation ----------
s = pres.addSlide({ masterName: 'CONTENT', sectionTitle: 'Recommendation' });
s.addText('Three recommendations for the first campaign', { placeholder: 'title' });
sub(s, 'Each rule was agreed with Lily before this project\'s results (earlier figures seen, disclosed); every figure checked by a separate AI session (QA)');
const recs = [
  ['WHO', '43.7%', 'of casual trips are everyday-style: short, weekday, daytime', 'Target these riders first', HEX.cas],
  ['WHEN', 'Summer', 'Spring had 0.46 of summer\'s trips (bar: 0.50); close call', 'Launch June–August', HEX.dark],
  ['WHERE', '10', 'busiest stable corners for these trips; 7 are lakefront or visitor sites', 'Test at visitor and member-busy corners', HEX.ink],
];
recs.forEach((r, i) => {
  const x = 0.6 + i * 4.1;
  card(s, x, 2.0, 3.8, 3.9, `rec${i}`);
  s.addText(r[0], { x: x + 0.3, y: 2.2, w: 3.2, h: 0.4, fontSize: 14, bold: true, color: r[4], isTextBox: true, margin: 0, objectName: `recLabel${i}` });
  s.addText(r[1], { x: x + 0.3, y: 2.65, w: 3.2, h: 1.0, fontSize: 48, bold: true, color: C.text1, fontFace: 'Cambria', isTextBox: true, margin: 0, objectName: `recNum${i}` });
  s.addText(r[2], { x: x + 0.3, y: 3.75, w: 3.2, h: 1.0, fontSize: 15, color: C.text2, isTextBox: true, margin: 0, valign: 'top', objectName: `recFact${i}` });
  s.addText(r[3], { x: x + 0.3, y: 4.95, w: 3.2, h: 0.7, fontSize: 16, bold: true, color: C.text1, isTextBox: true, margin: 0, valign: 'top', objectName: `recAct${i}` });
});
s.addText('Timing on site: below the 40% planning cutoff, so the campaign team chooses the hours. Starting point: the busiest stable slots, Mon, Wed, Thu, Fri 15:00–18:00 and Fri 12:00–15:00.', { x: 0.6, y: 6.2, w: 12.1, h: 0.45, fontSize: 15, color: C.text2, italic: true, isTextBox: true, margin: 0, objectName: 'timing' });
s.addNotes('Who: 43.74% (2025), 42.73% (2024), threshold 30%; not a close call (13.74 points from 30, band 4.19). When: 167,988 / 364,912 = 0.460 (2025) < 0.50; 2024 182,257 / 364,274 = 0.5003. Where: 10 corners, 2025 top 10 and 2024 top 20; 7 visitor sites (judgement); member-busy corners added to the test pool (Lily, ANALYSE-02 A). Timing: busiest stable slots hold 34.54% as a corner average, below the 40% cutoff; 35.12% of all visits.');

// ---------- 3. How they ride ----------
pres.addSection({ title: 'Findings' });
s = pres.addSlide({ masterName: 'CONTENT', sectionTitle: 'Findings' });
s.addText('Member trips peak at 8am and 5pm; casual at 5pm', { placeholder: 'title' });
sub(s, 'Share of each group\'s weekday trips by start hour, 2025');
const hrs = Array.from({ length: 24 }, (_, i) => `${i}`);
s.addChart(pres.charts.LINE, [
  { name: 'Member', labels: hrs, values: H.member.map(v => v / 100) },
  { name: 'Casual', labels: hrs, values: H.casual.map(v => v / 100) },
], { x: 0.6, y: 1.8, w: 8.0, h: 4.9, chartColors: [HEX.mem, HEX.cas], lineSize: 2.5, lineDataSymbol: 'none', showLegend: true, legendPos: 't', legendFontSize: 13, legendColor: HEX.ink, valAxisLabelFormatCode: '0%', valAxisMinVal: 0, valAxisMaxVal: 0.13, catAxisTitle: 'Start hour (Chicago time)', showCatAxisTitle: true, catAxisTitleColor: HEX.soft, catAxisTitleFontSize: 12, ...axis, objectName: 'hourChart' });
const stats = [['8.7 vs 11.9 min', 'typical trip, member vs casual'], ['23% vs 37%', 'of trips at weekends, member vs casual'], ['15.7% vs 7.4%', 'of trips start 6–9am, member vs casual']];
stats.forEach((st, i) => {
  card(s, 9.0, 1.8 + i * 1.65, 3.7, 1.45, `stat${i}`);
  s.addText(st[0], { x: 9.25, y: 1.92 + i * 1.65, w: 3.3, h: 0.6, fontSize: 24, bold: true, color: C.text1, fontFace: 'Cambria', isTextBox: true, margin: 0, objectName: `statNum${i}` });
  s.addText(st[1], { x: 9.25, y: 2.55 + i * 1.65, w: 3.3, h: 0.6, fontSize: 14, color: C.text2, isTextBox: true, margin: 0, valign: 'top', objectName: `statLbl${i}` });
});
s.addNotes('Hour chart: 15 H2 (weekday trips, 2025): member 08:00 8.36%, 17:00 11.87%; casual 08:00 4.27%, 17:00 11.00%. Medians 2025: casual 11.89, member 8.74 min (10 D1). Weekend shares 2025: casual 37.1% (20.6 + 16.5), member 23.3% (12.6 + 10.7) (10 D2). 06:00-09:00 all days 2025: member 15.71%, casual 7.39% (15 H3; 2024 15.14% vs 7.32%).');

// ---------- 4. Who ----------
s = pres.addSlide({ masterName: 'CONTENT', sectionTitle: 'Findings' });
s.addText('Who: 43.7% of casual trips already look like member trips', { placeholder: 'title' });
sub(s, 'Everyday-style share of casual trips (weekday, starting 6:00am–7:59pm, 30 minutes or less); agreed threshold: 30%');
s.addChart(pres.charts.BAR, [{ name: 'Everyday-style share', labels: ['2024', '2025'], values: [0.4273, 0.4374] }],
  { x: 0.6, y: 1.8, w: 6.2, h: 4.9, barDir: 'col', chartColors: [HEX.dark], showValue: true, dataLabelPosition: 'outEnd', dataLabelFormatCode: '0.00%', valAxisLabelFormatCode: '0%', valAxisMinVal: 0, valAxisMaxVal: 0.5, showLegend: false, barGapWidthPct: 80, ...axis, objectName: 'whoChart' });
card(s, 7.3, 1.8, 5.4, 2.2, 'whyCard');
s.addText([
  { text: 'Why it matters', options: { bold: true, fontSize: 16, color: HEX.ink, breakLine: true } },
  { text: 'Everyday-style casual trips share the main member trip pattern: it covers 63% of member trips. Whether these riders convert is for the test.', options: { fontSize: 15, color: HEX.soft } },
], { x: 7.55, y: 1.95, w: 4.9, h: 1.9, isTextBox: true, margin: 0, valign: 'top', objectName: 'whyText' });
card(s, 7.3, 4.25, 5.4, 2.45, 'catchCard');
s.addText([
  { text: 'The catch', options: { bold: true, fontSize: 16, color: HEX.ink, breakLine: true } },
  { text: 'The pattern describes trips, not people: many are at visitor sites, but who makes them is unknown. Whether these riders buy a membership is what the test measures.', options: { fontSize: 15, color: HEX.soft } },
], { x: 7.55, y: 4.4, w: 4.9, h: 2.15, isTextBox: true, margin: 0, valign: 'top', objectName: 'catchText' });
s.addNotes('W1: 2025 837,991 of 1,915,675 = 43.74%; 2024 853,920 of 1,998,618 = 42.73%. A1 band 4.19 points (cleaning), share 13.74 points from 30: not a close call. A2 (without round trips) 40.57%, same side; its denominator 1,310,000 is unverified [U]. Members: 63.34% (W6). The 30% line is described in text, not drawn, in this deck.');

// ---------- 5. When ----------
s = pres.addSlide({ masterName: 'CONTENT', sectionTitle: 'Findings' });
s.addText('When: launch in summer, a close call across years', { placeholder: 'title' });
sub(s, 'Everyday-style casual trips in spring (Mar–May) and summer (Jun–Aug)');
s.addChart(pres.charts.BAR, [
  { name: 'Spring (Mar–May)', labels: ['2024', '2025'], values: [182257, 167988] },
  { name: 'Summer (Jun–Aug)', labels: ['2024', '2025'], values: [364274, 364912] },
], { x: 0.6, y: 1.8, w: 7.2, h: 4.9, barDir: 'col', barGrouping: 'clustered', chartColors: [HEX.grey, HEX.dark], showValue: true, dataLabelPosition: 'outEnd', dataLabelFormatCode: '#,##0', valAxisLabelFormatCode: '#,##0', valAxisMinVal: 0, showLegend: true, legendPos: 't', legendFontSize: 13, legendColor: HEX.ink, ...axis, objectName: 'whenChart' });
[['2025', '0.46', 'spring ÷ summer: below the 0.50 bar → summer'], ['2024', '0.50', 'would have said spring, by 0.0003']].forEach((r, i) => {
  card(s, 8.3, 1.8 + i * 2.15, 4.4, 1.95, `whenCard${i}`);
  s.addText(r[0], { x: 8.55, y: 1.95 + i * 2.15, w: 1.2, h: 0.4, fontSize: 14, bold: true, color: C.text2, isTextBox: true, margin: 0, objectName: `whenYear${i}` });
  s.addText(r[1], { x: 8.55, y: 2.3 + i * 2.15, w: 3.9, h: 0.75, fontSize: 36, bold: true, color: C.text1, fontFace: 'Cambria', isTextBox: true, margin: 0, objectName: `whenNum${i}` });
  s.addText(r[2], { x: 8.55, y: 3.05 + i * 2.15, w: 3.9, h: 0.6, fontSize: 14, color: C.text2, isTextBox: true, margin: 0, valign: 'top', objectName: `whenLbl${i}` });
});
s.addText('The newest year decides, as agreed; Lily accepted summer.', { x: 8.3, y: 6.15, w: 4.4, h: 0.5, fontSize: 14, italic: true, color: C.text2, isTextBox: true, margin: 0, objectName: 'whenNote' });
s.addNotes('N1: 2025 167,988 / 364,912 = 0.460; 2024 182,257 / 364,274 = 0.5003. Close call reported (A3); 2025 decides. The 2025 gap is mostly May (77,966 vs 94,645 in 2024); why is unknown. Members 0.623, leisure-style casual 0.359 (derived from N2).');

// ---------- 6. Where ----------
s = pres.addSlide({ masterName: 'CONTENT', sectionTitle: 'Findings' });
s.addText('Where: 7 of the 10 top corners are visitor sites', { placeholder: 'title' });
sub(s, 'Everyday-style casual trips starting or ending at each corner, 2025; all 10 are also in the 2024 top 20');
const corners = [['Navy Pier', 30889, 'v'], ['DuSable LSD & Monroe St', 16301, 'v'], ['DuSable LSD & North Blvd', 13057, 'v'], ['Michigan Ave & Oak St', 12733, 'o'], ['Millennium Park', 11310, 'v'], ['Shedd Aquarium', 11044, 'v'], ['Kingsbury St & Kinzie St', 10704, 'c'], ['Theater on the Lake', 10358, 'v'], ['Canal St & Madison St', 9498, 'c'], ['Dusable Harbor', 8776, 'v']].reverse();
const lab = corners.map(c => c[0]);
const ser = (k, n) => ({ name: n, labels: lab, values: corners.map(c => (c[2] === k ? c[1] : 0)) });
s.addChart(pres.charts.BAR, [ser('v', 'Visitor site'), ser('c', 'Member-busy'), ser('o', 'Other')],
  { x: 0.6, y: 1.8, w: 8.4, h: 4.95, barDir: 'bar', barGrouping: 'stacked', chartColors: ['7B4FB0', '008C7A', 'A6761D'], showValue: false, valAxisLabelFormatCode: '#,##0', valAxisMinVal: 0, showLegend: true, legendPos: 't', legendFontSize: 13, legendColor: HEX.ink, barGapWidthPct: 40, ...axis, objectName: 'whereChart' });
card(s, 9.4, 1.8, 3.3, 4.95, 'whereCard');
s.addText([
  { text: 'What we did', options: { bold: true, fontSize: 16, color: HEX.ink, breakLine: true } },
  { text: 'Kept the agreed rule, and asked Lily. She chose to add member-busy corners to the test pool. Comparing the two kinds of corner is a test question; the test may not have enough conversions to settle it.', options: { fontSize: 15, color: HEX.soft, breakLine: true } },
  { text: ' ', options: { fontSize: 8, breakLine: true } },
  { text: 'Member-busy = also in the member top 10; it says nothing about trip purpose. The 10 are a descriptive shortlist: campaign corners are drawn at random.', options: { fontSize: 12, color: HEX.soft } },
], { x: 9.6, y: 1.95, w: 2.9, h: 4.65, isTextBox: true, margin: 0, valign: 'top', objectName: 'whereText' });
s.addNotes('P2: Navy Pier 30,889 (rank 1 both years); DuSable Lake Shore Dr & Monroe St 16,301; DuSable Lake Shore Dr & North Blvd 13,057; Michigan Ave & Oak St 12,733; Millennium Park 11,310; Shedd Aquarium 11,044; Kingsbury St & Kinzie St 10,704; Theater on the Lake 10,358; Canal St & Madison St 9,498 (2024 rank 14); Dusable Harbor 8,776. Member-busy = in the member top 10 (P6). Navy Pier still ranks 1 with its two docks counted separately (P5). Station coverage 79.82% (P1). LSD = Lake Shore Drive.');

// ---------- 7. The test and the ask ----------
pres.addSection({ title: 'Next steps' });
s = pres.addSlide({ masterName: 'CONTENT', sectionTitle: 'Next steps' });
s.addText('Approved in principle: develop a summer test', { placeholder: 'title' });
sub(s, 'Executives approved development (Decision A); launch and spend need a second approval (Decision B)');
const steps = [['1', 'Pair corners', 'Pool beyond the 10-corner shortlist: lakefront and member-busy'], ['2', 'Draw at random', 'In each pair, a random draw picks the campaign corner'], ['3', 'Run in summer', 'Signage and staff; hours chosen by the campaign team'], ['4', 'Measure', 'Estimated effect: conversion rate at campaign minus comparison corners, adjusted for the pre-launch gap']];
steps.forEach((st, i) => {
  const x = 0.6 + i * 3.1;
  s.addShape(pres.shapes.OVAL, { x, y: 1.9, w: 0.7, h: 0.7, fill: { color: C.accent1 }, line: { color: C.accent1 }, objectName: `stepDot${i}` });
  s.addText(st[0], { x, y: 1.9, w: 0.7, h: 0.7, fontSize: 20, bold: true, color: C.background1, align: 'center', valign: 'middle', isTextBox: true, margin: 0, objectName: `stepNum${i}` });
  s.addText(st[1], { x, y: 2.75, w: 2.8, h: 0.45, fontSize: 17, bold: true, color: C.text1, isTextBox: true, margin: 0, objectName: `stepHead${i}` });
  s.addText(st[2], { x, y: 3.2, w: 2.8, h: 0.9, fontSize: 14, color: C.text2, isTextBox: true, margin: 0, valign: 'top', objectName: `stepText${i}` });
});
card(s, 0.6, 4.45, 12.1, 2.25, 'needsCard');
s.addText([
  { text: 'Before launch and spend (Decision B), Lily returns with', options: { bold: true, fontSize: 16, color: HEX.ink, breakLine: true } },
  { text: 'Tracking that links a rider\'s casual trips, campaign exposure and membership purchase', options: { bullet: true, fontSize: 15, color: HEX.soft, breakLine: true } },
  { text: 'Approval from the owner of rider data (analysts receive group totals only)', options: { bullet: true, fontSize: 15, color: HEX.soft, breakLine: true } },
  { text: 'A priced staffing and signage plan with a spending cap and corner count (planning estimate [A]: about 15 staffed hours per corner per week; 5 corners = 75 hours)', options: { bullet: true, fontSize: 15, color: HEX.soft } },
], { x: 0.85, y: 4.6, w: 11.6, h: 2.0, isTextBox: true, margin: 0, valign: 'top', paraSpaceAfter: 4, objectName: 'needsText' });
s.addNotes('EXEC-02 (2026-12-12): executives accepted Decision A only; launch and spending unauthorised until Lily returns with tracking, data-owner approval and a priced plan with a spending cap and corner count. Test design: brief A6-A7 (Lily chose stronger evaluation first: random draw within pairs); pool includes member-busy corners (ANALYSE-02 A); pairing method built in the final stage (change register #3). Success = campaign minus comparison conversion rate, adjusted for the pre-launch difference. Tracking and approvals: brief §5 unknowns; change register #1.');

// ---------- 8. Limits ----------
s = pres.addSlide({ masterName: 'CONTENT', sectionTitle: 'Next steps' });
s.addText('What the data can\'t tell us, most important first', { placeholder: 'title' });
sub(s, 'Each limit is answered by the test or stated, not hidden');
const lims = [['A trip pattern, not a type of person', 'Many of these trips are at visitor sites; who makes them is unknown. The test shows who converts.'], ['Trips are not riders', 'No rider ID: a share of trips is not a share of people.'], ['When is a close call', '2024 would have favoured spring; the rules don\'t measure random variation.'], ['3 in 10 e-bike trips have no station', 'E-bikes rose to 65% of casual trips, so station results miss a growing share.']];
s.addText('Also: the data is up to 11 months older than the newest published data; weather, events and pass types are not separated.', { x: 0.6, y: 6.5, w: 12.1, h: 0.4, fontSize: 14, color: C.text2, italic: true, isTextBox: true, margin: 0, objectName: 'limAlso' });
lims.forEach((l, i) => {
  const x = 0.6 + (i % 2) * 6.15, y = 1.85 + Math.floor(i / 2) * 2.45;
  card(s, x, y, 5.95, 2.2, `lim${i}`);
  s.addText(`${i + 1}`, { x: x + 0.25, y: y + 0.2, w: 0.6, h: 0.7, fontSize: 32, bold: true, color: C.accent1, fontFace: 'Cambria', isTextBox: true, margin: 0, objectName: `limNum${i}` });
  s.addText(l[0], { x: x + 0.95, y: y + 0.25, w: 4.8, h: 0.5, fontSize: 17, bold: true, color: C.text1, isTextBox: true, margin: 0, objectName: `limHead${i}` });
  s.addText(l[1], { x: x + 0.95, y: y + 0.8, w: 4.8, h: 1.2, fontSize: 15, color: C.text2, isTextBox: true, margin: 0, valign: 'top', objectName: `limText${i}` });
});
s.addNotes('Limits ranked by how much they could change a recommendation. Also: data age (2025 up to 11 months older than the newest published data); weather, events and pass types not separated; A2 denominator unverified; member same-slot comparison not given. E-bike shares: casual 51.72% (2024) to 65.13% (2025); start-station coverage of e-bike trips 69.63% casual, 67.58% member (15 B1-B2).');

// ---------- Appendix ----------
pres.addSection({ title: 'Appendix' });
s = pres.addSlide({ masterName: 'CONTENT', sectionTitle: 'Appendix' });
s.addText('Appendix A: definitions', { placeholder: 'title' });
const defs = [['Casual / member', 'The publisher\'s label on each trip; members pay yearly'], ['Everyday-style trip', 'Casual, Monday–Friday (holidays count as weekdays), starting 06:00–19:59 Chicago time, 30 minutes or less'], ['Corner', 'A street corner, counting any docks there as one location'], ['Visitor site', 'Lakefront or attraction corner (analysts\' judgement)'], ['Member-busy corner', 'Also in the 2025 member top 10 (not a trip purpose)'], ['Timing slot', 'A weekday 3-hour block; share = average of the corners\' shares']];
s.addTable([[{ text: 'Term', options: { bold: true, color: 'FFFFFF', fill: { color: HEX.ink } } }, { text: 'Meaning', options: { bold: true, color: 'FFFFFF', fill: { color: HEX.ink } } }], ...defs.map(d => [{ text: d[0], options: { bold: true } }, d[1]])],
  { x: 0.6, y: 1.5, w: 12.1, colW: [3.2, 8.9], fontSize: 15, color: HEX.ink, border: { type: 'solid', pt: 0.75, color: HEX.grid }, rowH: 0.62, objectName: 'defTable' });
s.addNotes('Definitions from the stakeholder brief §2 and the accepted results.');

s = pres.addSlide({ masterName: 'CONTENT', sectionTitle: 'Appendix' });
s.addText('Appendix B: how the work was done', { placeholder: 'title' });
const how = [['Data', '11.4 million trips released by the publisher (bikes and e-scooters), Chicago, 2024–2025; 10,982,861 bike trips after cleaning'], ['Cleaning', 'Removed e-scooters, duplicates, trips under 1 minute or over 24 hours, depot trips; one name per station'], ['Rules first', 'Thresholds (30%, 0.50, top 10/top 20, 40%) agreed with Lily before this project\'s results; the team had seen earlier figures from this data (disclosed in the brief)'], ['Checks', 'Every figure from a saved query; a separate AI session (QA) traced each; AI errors caught are logged'], ['Tools', 'PostgreSQL (SQL), Python, Tableau Public; AI-assisted (Claude), stakeholder role simulated (GPT)']];
s.addTable(how.map(h => [{ text: h[0], options: { bold: true } }, h[1]]),
  { x: 0.6, y: 1.5, w: 12.1, colW: [2.4, 9.7], fontSize: 15, color: HEX.ink, border: { type: 'solid', pt: 0.75, color: HEX.grid }, rowH: 0.75, objectName: 'howTable' });
s.addNotes('Raw 11,413,562 trips; clean 10,982,861 (cleaning audit §4). Cleaning removed 5.71% of casual and 2.67% of member trips.');

(async () => {
  await pres.writeFile({ fileName: 'cyclistic_share_deck.pptx' });
  await applyTheme('cyclistic_share_deck.pptx', THEME);
  console.log('ok');
})();
