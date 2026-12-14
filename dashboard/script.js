// ============================================================
// SCRIPT.JS - Dashboard Admin Dapur Manis
// Mengatur perpindahan tab panel dan perubahan teks header dinamis
// ============================================================

const judulHeader = {
    'panel-ringkasan': { 
        title: 'Ringkasan Penjualan & Grafik', 
        sub: 'Pantau performa omzet, distribusi pembayaran, status pesanan, dan stok toko.' 
    },
    'panel-katalog': { 
        title: 'Manajemen Katalog & Stok', 
        sub: 'Kelola harga jual, modal, dan persediaan produk secara real-time.' 
    },
    'panel-produk': { 
        title: 'Manajemen Menu & Produk (CRUD)', 
        sub: 'Tambah menu baru, ubah nama/deskripsi, atau hapus produk dari database.' 
    },
    'panel-dapur': { 
        title: 'Antrean Dapur & Transaksi Pesanan', 
        sub: 'Pantau status produksi harian dan riwayat pesanan masuk dari storefront.' 
    },
    'panel-voucher': { 
        title: 'Pengaturan Kupon & Promo', 
        sub: 'Sesuaikan aturan diskon dan minimum belanja kupon spesial.' 
    },
    'panel-analitik': { 
        title: 'Laporan Analitik & View Agregat', 
        sub: 'Ringkasan performa penjualan berdasarkan kategori dan metode pembayaran.' 
    },
    'panel-join': { 
        title: 'Analisis Relasi Multi-Table JOIN', 
        sub: 'Detail pesanan kue custom (multi add-on) dan evaluasi penggunaan voucher pelanggan.' 
    }
};

function gantiTab(idPanel, btnEl) {
    document.querySelectorAll('.content-panel').forEach(function(p) {
        p.classList.remove('aktif');
    });

    document.querySelectorAll('.nav-link').forEach(function(b) {
        b.classList.remove('aktif');
    });

    const panelAktif = document.getElementById(idPanel);
    if (panelAktif) panelAktif.classList.add('aktif');
    if (btnEl) btnEl.classList.add('aktif');

    if (judulHeader[idPanel]) {
        const titleEl = document.getElementById('headerTitle');
        const subEl = document.getElementById('headerSubtitle');
        if (titleEl) titleEl.textContent = judulHeader[idPanel].title;
        if (subEl) subEl.textContent = judulHeader[idPanel].sub;
    }

    // Simpan tab terakhir di sessionStorage agar tetap di menu yang sama setelah submit form / reload
    sessionStorage.setItem('dapurmanis_active_tab', idPanel);
}

// ============================================================
// LOGIKA COLLAPSIBLE SIDEBAR (TUTUP / LEBARKAN)
// ============================================================
function toggleSidebar() {
    if (window.innerWidth <= 900) {
        document.body.classList.toggle('sidebar-mobile-open');
    } else {
        document.body.classList.toggle('sidebar-collapsed');
        const isCollapsed = document.body.classList.contains('sidebar-collapsed');
        localStorage.setItem('dapurmanis_sidebar_collapsed', isCollapsed ? '1' : '0');
        updateSidebarToggleBtn(isCollapsed);
    }
}

function updateSidebarToggleBtn(isCollapsed) {
    const iconTopbar = document.querySelector('#topbarToggleBtn i');
    if (iconTopbar) {
        if (isCollapsed) {
            iconTopbar.className = 'fa-solid fa-bars-staggered';
        } else {
            iconTopbar.className = 'fa-solid fa-bars';
        }
    }
}

document.addEventListener('DOMContentLoaded', function() {
    // Pulihkan tab menu terakhir (agar tidak kembali ke Ringkasan setelah klik Simpan / Update)
    const savedTab = sessionStorage.getItem('dapurmanis_active_tab');
    if (savedTab && document.getElementById(savedTab)) {
        const targetBtn = document.querySelector('.nav-link[onclick*="' + savedTab + '"]');
        gantiTab(savedTab, targetBtn);
    }

    // Reset tab tersimpan saat admin klik Logout
    const logoutBtn = document.querySelector('a[href*="logout=true"]');
    if (logoutBtn) {
        logoutBtn.addEventListener('click', function() {
            sessionStorage.removeItem('dapurmanis_active_tab');
        });
    }

    // Pulihkan status sidebar dari localStorage untuk layar desktop
    if (window.innerWidth > 900) {
        const isCollapsed = localStorage.getItem('dapurmanis_sidebar_collapsed') === '1';
        if (isCollapsed) {
            document.body.classList.add('sidebar-collapsed');
            updateSidebarToggleBtn(true);
        }
    }

    const btnSidebar = document.getElementById('sidebarCollapseBtn');
    if (btnSidebar) {
        btnSidebar.addEventListener('click', toggleSidebar);
    }

    const btnTopbar = document.getElementById('topbarToggleBtn');
    if (btnTopbar) {
        btnTopbar.addEventListener('click', toggleSidebar);
    }

    const backdrop = document.getElementById('sidebarBackdrop');
    if (backdrop) {
        backdrop.addEventListener('click', function() {
            document.body.classList.remove('sidebar-mobile-open');
        });
    }

    // Icon Picker (Klik untuk pilih ikon voucher tanpa mengetik)
    const iconBtn = document.getElementById('iconPickerBtn');
    const iconPopover = document.getElementById('iconPickerPopover');
    const iconInput = document.getElementById('iconPromoInput');

    if (iconBtn && iconPopover && iconInput) {
        iconBtn.addEventListener('click', function(e) {
            e.stopPropagation();
            iconPopover.classList.toggle('buka');
        });

        iconPopover.querySelectorAll('.icon-opt').forEach(function(opt) {
            opt.addEventListener('click', function() {
                const chosen = opt.getAttribute('data-icon');
                iconInput.value = chosen;
                iconBtn.textContent = chosen;
                iconPopover.querySelectorAll('.icon-opt').forEach(function(o) {
                    o.classList.remove('aktif');
                });
                opt.classList.add('aktif');
                iconPopover.classList.remove('buka');
            });
        });

        document.addEventListener('click', function(e) {
            if (!iconPopover.contains(e.target) && e.target !== iconBtn) {
                iconPopover.classList.remove('buka');
            }
        });
    }

    inisialisasiSemuaTabelPaginasi();
});

// ============================================================================
// PAGINATION & MULTI-FILTER ENGINE UNTUK SEMUA TABEL DASHBOARD
// ============================================================================
function ekstrakTeksSel(td) {
    if (!td) return '';
    const parts = [];
    const inputs = td.querySelectorAll('input[type="text"], input[type="number"], input[type="date"]');
    inputs.forEach(function(inp) {
        if (inp.value) parts.push(inp.value);
    });
    const selects = td.querySelectorAll('select');
    selects.forEach(function(sel) {
        if (sel.selectedIndex >= 0 && sel.options[sel.selectedIndex]) {
            parts.push(sel.options[sel.selectedIndex].text);
            parts.push(sel.value);
        }
    });
    const cloneText = td.textContent ? td.textContent.replace(/\s+/g, ' ').trim() : '';
    if (cloneText) parts.push(cloneText);
    return parts.join(' ').trim();
}

function ekstrakTeksBaris(tr) {
    const cells = tr.querySelectorAll('td');
    const allText = [];
    cells.forEach(function(td) {
        allText.push(ekstrakTeksSel(td));
    });
    return allText.join(' ').toLowerCase();
}

function buatDaftarHalaman(currentPage, totalPages) {
    const pages = [];
    if (totalPages <= 7) {
        for (let i = 1; i <= totalPages; i++) pages.push(i);
        return pages;
    }
    pages.push(1);
    if (currentPage > 3) pages.push('...');
    const start = Math.max(2, currentPage - 1);
    const end = Math.min(totalPages - 1, currentPage + 1);
    for (let i = start; i <= end; i++) pages.push(i);
    if (currentPage < totalPages - 2) pages.push('...');
    pages.push(totalPages);
    return pages;
}

function inisialisasiSemuaTabelPaginasi() {
    const tables = document.querySelectorAll('table[data-paginated="true"]');
    tables.forEach(function(table) {
        const tableId = table.id;
        const tbody = table.querySelector('tbody');
        if (!tbody) return;

        const allRows = Array.from(tbody.querySelectorAll('tr'));
        const toolbar = document.querySelector(`.table-toolbar[data-for="${tableId}"]`);
        const paginationEl = document.querySelector(`.table-pagination[data-for="${tableId}"]`);
        if (!paginationEl) return;

        const searchInput = toolbar ? toolbar.querySelector('.tbl-search') : null;
        const filterSelects = toolbar ? Array.from(toolbar.querySelectorAll('.tbl-filter')) : [];
        const perPageSelect = toolbar ? toolbar.querySelector('.tbl-per-page') : null;

        let currentPage = 1;
        let perPage = perPageSelect ? parseInt(perPageSelect.value, 10) || 10 : 10;

        const emptyRow = document.createElement('tr');
        emptyRow.className = 'empty-filter-row';
        emptyRow.style.display = 'none';
        const colCount = table.querySelectorAll('thead th').length || 6;
        emptyRow.innerHTML = `<td colspan="${colCount}" style="text-align:center; padding:24px; color:var(--text-muted); font-style:italic;"><i class="fa-solid fa-filter-circle-xmark" style="margin-right:6px;"></i> Tidak ada data yang cocok dengan pencarian / filter.</td>`;
        tbody.appendChild(emptyRow);

        function renderTabel() {
            const keyword = searchInput ? searchInput.value.trim().toLowerCase() : '';
            const activeFilters = filterSelects
                .map(function(sel) {
                    return {
                        col: parseInt(sel.getAttribute('data-col'), 10),
                        val: sel.value.trim().toLowerCase()
                    };
                })
                .filter(function(f) { return f.val !== ''; });

            const filteredRows = allRows.filter(function(row) {
                if (keyword && !ekstrakTeksBaris(row).includes(keyword)) {
                    return false;
                }
                const cells = row.querySelectorAll('td');
                for (let i = 0; i < activeFilters.length; i++) {
                    const f = activeFilters[i];
                    const cellText = ekstrakTeksSel(cells[f.col]).toLowerCase();
                    if (!cellText.includes(f.val)) {
                        return false;
                    }
                }
                return true;
            });

            const totalItems = filteredRows.length;
            const totalPages = Math.max(1, Math.ceil(totalItems / perPage));
            if (currentPage > totalPages) currentPage = totalPages;

            const startIdx = (currentPage - 1) * perPage;
            const endIdx = Math.min(startIdx + perPage, totalItems);

            allRows.forEach(function(r) { r.style.display = 'none'; });
            if (totalItems === 0) {
                emptyRow.style.display = '';
            } else {
                emptyRow.style.display = 'none';
                for (let i = startIdx; i < endIdx; i++) {
                    filteredRows[i].style.display = '';
                }
            }

            // Render Info & Page Tabs (1, 2, 3, dst)
            const infoTeks = totalItems === 0
                ? 'Menampilkan 0 data'
                : `Menampilkan <strong>${startIdx + 1}&ndash;${endIdx}</strong> dari <strong>${totalItems}</strong> data` +
                  (totalItems < allRows.length ? ` (difilter dari ${allRows.length} total)` : '');

            const pageItems = buatDaftarHalaman(currentPage, totalPages);
            let buttonsHtml = `
                <button type="button" class="page-btn" data-page="${currentPage - 1}" ${currentPage === 1 ? 'disabled' : ''} title="Halaman Sebelumnya">
                    <i class="fa-solid fa-chevron-left"></i>
                </button>
            `;

            pageItems.forEach(function(p) {
                if (p === '...') {
                    buttonsHtml += `<span class="page-ellipsis">&hellip;</span>`;
                } else {
                    buttonsHtml += `<button type="button" class="page-btn ${p === currentPage ? 'active' : ''}" data-page="${p}">${p}</button>`;
                }
            });

            buttonsHtml += `
                <button type="button" class="page-btn" data-page="${currentPage + 1}" ${currentPage === totalPages ? 'disabled' : ''} title="Halaman Berikutnya">
                    <i class="fa-solid fa-chevron-right"></i>
                </button>
            `;

            paginationEl.innerHTML = `
                <div class="pagination-info">${infoTeks}</div>
                <div class="pagination-controls">${buttonsHtml}</div>
            `;

            paginationEl.querySelectorAll('.page-btn[data-page]').forEach(function(btn) {
                btn.addEventListener('click', function() {
                    if (btn.disabled) return;
                    const targetPage = parseInt(btn.getAttribute('data-page'), 10);
                    if (targetPage >= 1 && targetPage <= totalPages && targetPage !== currentPage) {
                        currentPage = targetPage;
                        renderTabel();
                        const card = table.closest('.card-section');
                        if (card) card.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
                    }
                });
            });
        }

        if (searchInput) {
            searchInput.addEventListener('input', function() {
                currentPage = 1;
                renderTabel();
            });
        }

        filterSelects.forEach(function(sel) {
            sel.addEventListener('change', function() {
                currentPage = 1;
                renderTabel();
            });
        });

        if (perPageSelect) {
            perPageSelect.addEventListener('change', function() {
                perPage = parseInt(perPageSelect.value, 10) || 10;
                currentPage = 1;
                renderTabel();
            });
        }

        renderTabel();
    });
}