<%@ page contentType="text/html; charset=UTF-8" %>
<!doctype html>
<html>
<head>
  <meta charset="utf-8" />
  <title>Entity Relationship Diagram (Updated) - Full</title>
  <style>
    /* All styles inline so no external files needed */
    html,body{height:100%;margin:0;padding:0;background:#fff;font-family:"Segoe UI",Roboto,Arial,sans-serif;color:#222;}
    .page{padding:18px 24px;box-sizing:border-box;}
    .er-header{font-family:Georgia, "Times New Roman", serif; font-size:26px; font-weight:700; text-decoration:underline; margin:0 0 14px;}
    .controls{margin:10px 0 18px;}
    button{padding:6px 10px;margin-right:8px;}
    .diagram-wrap{display:flex; justify-content:center; align-items:flex-start;}
    /* ensure svg prints nicely */
    @media print { svg{ width:1000px !important; } body{-webkit-print-color-adjust:exact;} }
  </style>
</head>
<body>
  <div class="page">
    <h1 class="er-header">Entity Relationship Diagram (Updated):</h1>
    <div class="controls">
      <button id="downloadPng">Download PNG</button>
      <button id="downloadPdf">Download PDF</button>
    </div>

    <div class="diagram-wrap">
      <!-- BIG SVG canvas (vector; full diagram inside) -->
      <svg id="er" xmlns="http://www.w3.org/2000/svg"
           viewBox="0 0 1200 1700" width="1100" height="1500" preserveAspectRatio="xMidYMin meet">

        <defs>
          <marker id="arrow" markerWidth="12" markerHeight="12" refX="11" refY="6" orient="auto">
            <path d="M0,0 L12,6 L0,12 z" fill="#222"/>
          </marker>

          <style type="text/css"><![CDATA[
            .box { fill:#fff; stroke:#111; stroke-width:3; rx:8; ry:8; }
            .entity-title { font-weight:900; font-size:16px; fill:#111; text-anchor:middle; }
            .attr-text { font-size:12px; fill:#111; }
            .pk { font-weight:700; }
            .fk { font-style:italic; text-decoration:underline; fill:#444; font-size:11px; }
            .oval { fill:#fff; stroke:#111; stroke-width:1.4; }
            .diamond { fill:#fff; stroke:#111; stroke-width:1.6; }
            .connector { stroke:#111; stroke-width:2; fill:none; marker-end:url(#arrow); }
            .connector-thin { stroke:#111; stroke-width:1.2; stroke-dasharray:6 6; fill:none; }
            .card { font-weight:700; font-size:12px; fill:#111; }
            .small { font-size:11px; fill:#333; }
            .legend { font-size:12px; fill:#222; }
          ]]></style>
        </defs>

        <!-- ENTITIES (arranged in grid similar to your document) -->
        <!-- Row 1 -->
        <g id="product">
          <rect class="box" x="60" y="60" width="360" height="140"/>
          <text class="entity-title" x="240" y="92">PRODUCT</text>
          <text class="attr-text pk" x="90" y="125">id (PK)</text>
          <text class="attr-text" x="90" y="145">name</text>
          <text class="attr-text fk" x="90" y="165">category_id (FK)</text>
          <text class="attr-text fk" x="90" y="185">supplier_id (FK)</text>
        </g>

        <g id="category">
          <rect class="box" x="440" y="60" width="260" height="100"/>
          <text class="entity-title" x="570" y="92">CATEGORY</text>
          <text class="attr-text pk" x="468" y="125">id (PK)</text>
          <text class="attr-text" x="468" y="145">name</text>
        </g>

        <g id="supplier">
          <rect class="box" x="740" y="50" width="380" height="140"/>
          <text class="entity-title" x="930" y="85">SUPPLIER</text>
          <text class="attr-text pk" x="760" y="125">id (PK)</text>
          <text class="attr-text" x="760" y="145">company_name</text>
          <text class="attr-text" x="760" y="165">contact_name</text>
        </g>

        <!-- Row 2 -->
        <g id="product_details">
          <rect class="box" x="60" y="230" width="360" height="120"/>
          <text class="entity-title" x="240" y="262">PRODUCT_DETAILS</text>
          <text class="attr-text pk fk" x="90" y="295">product_id (PK / FK)</text>
          <text class="attr-text" x="90" y="315">description</text>
          <text class="attr-text" x="90" y="335">expiry_date</text>
        </g>

        <g id="buyer">
          <rect class="box" x="440" y="230" width="360" height="120"/>
          <text class="entity-title" x="620" y="262">BUYER</text>
          <text class="attr-text pk" x="468" y="295">id (PK)</text>
          <text class="attr-text" x="468" y="315">full_name</text>
          <text class="attr-text" x="468" y="335">email</text>
        </g>

        <g id="orders">
          <rect class="box" x="830" y="230" width="320" height="120"/>
          <text class="entity-title" x="990" y="262">ORDERS</text>
          <text class="attr-text pk" x="860" y="295">id (PK)</text>
          <text class="attr-text fk" x="860" y="315">buyer_id (FK)</text>
          <text class="attr-text" x="860" y="335">total_amount</text>
        </g>

        <!-- Row 3 -->
        <g id="order_item">
          <rect class="box" x="60" y="380" width="420" height="120"/>
          <text class="entity-title" x="270" y="412">ORDER_ITEM</text>
          <text class="attr-text pk" x="90" y="445">id (PK)</text>
          <text class="attr-text fk" x="90" y="465">order_id (FK)</text>
          <text class="attr-text fk" x="90" y="485">product_id (FK)</text>
          <text class="attr-text" x="260" y="465">quantity</text>
        </g>

        <g id="transport">
          <rect class="box" x="520" y="380" width="300" height="110"/>
          <text class="entity-title" x="670" y="415">TRANSPORT</text>
          <text class="attr-text pk" x="548" y="445">id (PK)</text>
          <text class="attr-text fk" x="548" y="465">order_id (FK)</text>
          <text class="attr-text" x="548" y="485">provider</text>
        </g>

        <g id="payment">
          <rect class="box" x="840" y="380" width="310" height="110"/>
          <text class="entity-title" x="995" y="415">PAYMENT</text>
          <text class="attr-text pk" x="860" y="445">id (PK)</text>
          <text class="attr-text fk" x="860" y="465">order_id (FK)</text>
          <text class="attr-text" x="860" y="485">amount</text>
        </g>

        <!-- Row 4 -->
        <g id="warehouse">
          <rect class="box" x="60" y="520" width="360" height="100"/>
          <text class="entity-title" x="240" y="555">WAREHOUSE</text>
          <text class="attr-text pk" x="90" y="585">id (PK)</text>
          <text class="attr-text" x="90" y="605">location</text>
        </g>

        <g id="inventory">
          <rect class="box" x="440" y="520" width="360" height="100"/>
          <text class="entity-title" x="620" y="555">INVENTORY</text>
          <text class="attr-text pk" x="468" y="585">id (PK)</text>
          <text class="attr-text fk" x="468" y="605">product_id (FK)</text>
          <text class="attr-text fk" x="620" y="605">warehouse_id (FK)</text>
        </g>

        <g id="review">
          <rect class="box" x="830" y="520" width="320" height="100"/>
          <text class="entity-title" x="990" y="555">REVIEW</text>
          <text class="attr-text pk" x="860" y="585">id (PK)</text>
          <text class="attr-text fk" x="860" y="605">product_id (FK)</text>
          <text class="attr-text fk" x="960" y="605">buyer_id (FK)</text>
        </g>

        <!-- bottom row compact -->
        <g id="account" transform="translate(60,660)">
          <rect class="box" x="0" y="0" width="360" height="100"/>
          <text class="entity-title" x="180" y="28">ACCOUNT</text>
          <text class="attr-text pk" x="22" y="58">id (PK)</text>
          <text class="attr-text" x="22" y="78">user_type, user_id</text>
        </g>

        <g id="admin" transform="translate(440,660)">
          <rect class="box" x="0" y="0" width="360" height="100"/>
          <text class="entity-title" x="180" y="28">ADMIN</text>
          <text class="attr-text pk" x="22" y="58">id (PK)</text>
          <text class="attr-text" x="22" y="78">username</text>
        </g>

        <g id="farmer" transform="translate(840,660)">
          <rect class="box" x="0" y="0" width="320" height="100"/>
          <text class="entity-title" x="160" y="28">FARMER</text>
          <text class="attr-text pk" x="22" y="58">id (PK)</text>
          <text class="attr-text" x="22" y="78">full_name</text>
        </g>

        <!-- ovals (attributes) - a few examples; add more if needed -->
        <ellipse class="oval" cx="30" cy="120" rx="28" ry="14"/><text class="small" x="30" y="124" text-anchor="middle">image</text>
        <ellipse class="oval" cx="30" cy="290" rx="44" ry="14"/><text class="small" x="30" y="294" text-anchor="middle">usage_instructions</text>
        <ellipse class="oval" cx="760" cy="190" rx="36" ry="14"/><text class="small" x="760" y="194" text-anchor="middle">phone</text>

        <!-- diamonds -->
        <g transform="translate(360,190)"><polygon class="diamond" points="0,0 34,22 0,44 -34,22"/><text class="small" x="0" y="30" text-anchor="middle">has</text></g>
        <g transform="translate(540,450)"><polygon class="diamond" points="0,0 34,22 0,44 -34,22"/><text class="small" x="0" y="30" text-anchor="middle">status</text></g>

        <!-- cardinality -->
        <text class="card" x="420" y="150">1</text><text class="card" x="510" y="150">M</text>

        <!-- connectors (angled and crossing) -->
        <path class="connector" d="M420,170 L500,140" />
        <path class="connector" d="M420,190 L730,120" />
        <path class="connector" d="M240,350 L240,260" />
        <path class="connector" d="M630,660 L520,520 L300,300" />
        <path class="connector" d="M630,660 L420,640 L300,620" />
        <path class="connector" d="M260,460 L640,330 L910,300" />
        <path class="connector" d="M300,500 L360,360 L240,270" />
        <path class="connector" d="M980,300 L700,300" />
        <path class="connector" d="M660,520 L900,360 L940,310" />
        <path class="connector" d="M975,540 L950,380 L950,330" />
        <path class="connector" d="M990,680 L700,520 L300,300" />
        <path class="connector" d="M990,680 L760,520 L700,340" />
        <path class="connector-thin" d="M240,820 L570,820" />
        <path class="connector-thin" d="M240,840 L980,840" />

        <!-- legend -->
        <rect x="60" y="900" width="420" height="120" rx="8" ry="8" fill="#fafafa" stroke="#ddd"/>
        <text class="legend" x="80" y="930">Legend: Rectangle = Entity | Oval = Attribute | Diamond = Relationship</text>
        <text class="legend" x="80" y="952">Bold = PK, Underlined italic = FK, Arrow points to referenced table.</text>

      </svg>
    </div>
  </div>

  <!-- export libs and scripts -->
  <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
  <script>
    async function svgToPngDataUrl(svgEl, scale = 3) {
      const svgString = new XMLSerializer().serializeToString(svgEl);
      const blob = new Blob([svgString], {type:'image/svg+xml;charset=utf-8'});
      const url = URL.createObjectURL(blob);
      const img = new Image();
      img.crossOrigin = 'anonymous';
      return new Promise((resolve,reject)=>{
        img.onload = () => {
          const canvas = document.createElement('canvas');
          canvas.width = img.width*scale; canvas.height = img.height*scale;
          const ctx = canvas.getContext('2d');
          ctx.fillStyle = '#ffffff';
          ctx.fillRect(0,0,canvas.width,canvas.height);
          ctx.drawImage(img,0,0,canvas.width,canvas.height);
          URL.revokeObjectURL(url);
          resolve(canvas.toDataURL('image/png'));
        };
        img.onerror = (e)=>{ URL.revokeObjectURL(url); reject(e); };
        img.src = url;
      });
    }

    document.getElementById('downloadPng').addEventListener('click', async ()=>{
      try{
        const svg = document.getElementById('er');
        const dataUrl = await svgToPngDataUrl(svg,3);
        const a = document.createElement('a'); a.href = dataUrl; a.download='er-diagram.png'; document.body.appendChild(a); a.click(); a.remove();
      }catch(e){ alert('PNG export failed: '+e); }
    });

    document.getElementById('downloadPdf').addEventListener('click', async ()=>{
      try{
        const { jsPDF } = window.jspdf;
        const svg = document.getElementById('er');
        const dataUrl = await svgToPngDataUrl(svg,3);
        const img = new Image(); img.src = dataUrl;
        img.onload = ()=>{
          const pdf = new jsPDF({orientation:'portrait', unit:'pt', format:'a4'});
          const pageW = pdf.internal.pageSize.getWidth(), pageH = pdf.internal.pageSize.getHeight();
          const margin = 20;
          const scale = Math.min((pageW-2*margin)/img.width, (pageH-2*margin)/img.height);
          const dw = img.width*scale, dh = img.height*scale;
          pdf.addImage(dataUrl,'PNG',(pageW-dw)/2,(pageH-dh)/2,dw,dh);
          pdf.save('er-diagram.pdf');
        };
      }catch(e){ alert('PDF export failed: '+e); }
    });

    // enable dragging groups (so you can fine-tune)
    (function(){
      const svg = document.getElementById('er');
      let sel=null, start=null;
      function pt(evt){ const p=svg.createSVGPoint(); p.x=evt.clientX; p.y=evt.clientY; return p.matrixTransform(svg.getScreenCTM().inverse()); }
      svg.addEventListener('mousedown', e=>{
        let g = e.target; while(g && g.nodeName!=='g') g=g.parentNode;
        if(!g || !g.id) return;
        // allow dragging for entity groups (ids that start with g- or known names)
        const allow = /^g-|^product$|^category$|^supplier$|^product_details$|^buyer$|^orders$|^order_item$|^transport$|^payment$|^warehouse$|^inventory$|^review$|^account$|^admin$|^farmer$/.test(g.id);
        if(!allow) return;
        sel = g; start = pt(e);
        e.preventDefault();
      });
      svg.addEventListener('mousemove', e=>{
        if(!sel) return;
        const p = pt(e); const dx = p.x - start.x, dy = p.y - start.y;
        const prev = sel.getAttribute('transform') || 'translate(0,0)';
        const m = prev.match(/translate\((-?\d+\.?\d*),\s*(-?\d+\.?\d*)\)/);
        let ox=0,oy=0; if(m){ox=parseFloat(m[1]); oy=parseFloat(m[2]);}
        sel.setAttribute('transform', `translate(${ox+dx},${oy+dy})`);
        start = p;
      });
      window.addEventListener('mouseup', ()=>{ sel=null; start=null; });
    })();
  </script>
</body>
</html>
