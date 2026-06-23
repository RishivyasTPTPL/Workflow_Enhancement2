var container = document.getElementById('controlAddIn');

ensureResponsiveStyles();

container.innerHTML =
    '<div class="tb-shell">' +
    '<section class="tb-activity-section">' +
    '<h2 class="tb-activity-title">Order and Task Queues</h2>' +
    '<div class="tb-title-line"></div>' +
    '<div class="tb-tile-strip">' +
    getActivityTileHtml('firstButton', 'Sales<br>Orders', '-', '#123f0b') +
    getActivityTileHtml('secondButton', 'Purchase<br>Orders', '-', '#d3a000') +
    getActivityTileHtml('thirdButton', 'Transfer<br>Orders', '-', '#d90000') +
    getActivityTileHtml('ttEntryButton', 'TT<br>Entry', '+', '#303030') +
    getActivityTileHtml('showTTEntriesButton', 'TT Entries', '-', '#123f0b') +
    '</div>' +
    '</section>' +
    '<div id="salesOrderList" class="tb-content"></div>' +
    '</div>';

document.getElementById('firstButton').onclick = function () {
    document.getElementById('salesOrderList').innerHTML =
        '<div style="padding:14px 16px; border:1px solid #d6d6d6; border-radius:6px; color:#444;">Loading sales orders...</div>';

    Microsoft.Dynamics.NAV.InvokeExtensibilityMethod('FirstButtonClicked', []);
};

document.getElementById('secondButton').onclick = function () {
    document.getElementById('salesOrderList').innerHTML =
        '<div style="padding:14px 16px; border:1px solid #d6d6d6; border-radius:6px; color:#444;">Loading purchase orders...</div>';

    Microsoft.Dynamics.NAV.InvokeExtensibilityMethod('SecondButtonClicked', []);
};

document.getElementById('thirdButton').onclick = function () {
    document.getElementById('salesOrderList').innerHTML =
        '<div style="padding:14px 16px; border:1px solid #d6d6d6; border-radius:6px; color:#444;">Loading transfer orders...</div>';

    Microsoft.Dynamics.NAV.InvokeExtensibilityMethod('ThirdButtonClicked', []);
};

document.getElementById('ttEntryButton').onclick = function () {
    //RVS
    speakFoundTT('TT');
    renderTTEntryForm();
};

document.getElementById('showTTEntriesButton').onclick = function () {
    document.getElementById('salesOrderList').innerHTML =
        '<div style="padding:14px 16px; border:1px solid #d6d6d6; border-radius:6px; color:#444;">Loading TT entries...</div>';

    Microsoft.Dynamics.NAV.InvokeExtensibilityMethod('ShowTTEntriesButtonClicked', []);
};

window.ShowSalesOrders = function (salesOrdersJson) {
    renderOrderList(
        salesOrdersJson,
        'firstButton',
        'Sales Orders',
        'Sales Order No.',
        'Sell-to Customer Name',
        'No sales orders found.',
        'Unable to load sales orders.');
};

window.ShowPurchaseOrders = function (purchaseOrdersJson) {
    renderOrderList(
        purchaseOrdersJson,
        'secondButton',
        'Purchase Orders',
        'Purchase Order No.',
        'Buy-from Vendor Name',
        'No purchase orders found.',
        'Unable to load purchase orders.');
};

window.ShowTransferOrders = function (transferOrdersJson) {
    renderOrderList(
        transferOrdersJson,
        'thirdButton',
        'Transfer Orders',
        'Transfer Order No.',
        'Transfer-to Name',
        'No transfer orders found.',
        'Unable to load transfer orders.');
};

window.ShowTTEntries = function (ttEntriesJson) {
    renderTTEntriesList(ttEntriesJson);
};

window.ShowTTEntryForm = function () {
    renderTTEntryForm();
};

function ensureResponsiveStyles() {
    var head = document.getElementsByTagName('head')[0];
    var viewport = document.querySelector('meta[name="viewport"]');
    var style = document.getElementById('threeButtonResponsiveStyles');

    document.documentElement.style.width = '100%';
    document.documentElement.style.minWidth = '0';
    document.body.style.width = '100%';
    document.body.style.minWidth = '0';
    document.body.style.overflowX = 'hidden';

    if (!viewport) {
        viewport = document.createElement('meta');
        viewport.name = 'viewport';
        viewport.content = 'width=device-width, initial-scale=1';
        head.appendChild(viewport);
    }

    if (style) {
        return;
    }

    style = document.createElement('style');
    style.id = 'threeButtonResponsiveStyles';
    style.textContent =
        'html,body,#controlAddIn{width:100%;min-width:0;height:100%;margin:0;overflow-x:hidden;}' +
        '*,*::before,*::after{box-sizing:border-box;}' +
        '.tb-shell{font-family:Segoe UI,Arial,sans-serif;width:100%;min-width:0;padding:16px;}' +
        '.tb-activity-section{width:100%;min-width:0;margin-bottom:18px;padding:10px 12px 12px;background:#c7c7c7;border:1px solid #a8a8a8;}' +
        '.tb-activity-title{margin:0;color:#111;font-size:22px;font-weight:500;line-height:1.2;}' +
        '.tb-title-line{height:2px;margin:8px 0 12px;background:#006783;}' +
        '.tb-tile-strip{display:grid;grid-template-columns:repeat(5,minmax(118px,1fr));gap:14px;width:100%;min-width:0;}' +
        '.tb-activity-tile{position:relative;display:flex;flex-direction:column;align-items:flex-start;min-height:158px;padding:10px 10px 16px;border:2px solid #111;border-radius:0;color:#ddd;cursor:pointer;text-align:left;font-family:Segoe UI,Arial,sans-serif;box-shadow:none;}' +
        '.tb-activity-tile:hover,.tb-activity-tile:focus{outline:2px solid #0078d4;outline-offset:2px;filter:brightness(1.06);}' +
        '.tb-tile-caption{min-height:42px;font-size:15px;font-weight:600;line-height:1.25;color:#d8d8d8;}' +
        '.tb-tile-count{margin-top:18px;font-size:34px;font-weight:300;line-height:1;color:#d8d8d8;}' +
        '.tb-tile-arrow{margin-top:8px;font-size:18px;line-height:1;color:#d8d8d8;}' +
        '.tb-tile-rule{display:block;width:100%;height:2px;margin-top:auto;background:#cfcfcf;}' +
        '.tb-content{max-height:650px;overflow:auto;min-width:0;}' +
        '.tb-panel{border:1px solid #d6d6d6;border-radius:6px;overflow:hidden;background:#fff;}' +
        '.tb-table-wrap{width:100%;overflow:auto;background:#fff;}' +
        '.tb-table{width:100%;border-collapse:collapse;font-size:14px;color:#000;}' +
        '.tb-table td{padding:10px 12px;border-bottom:1px solid #eee;vertical-align:top;}' +
        '.tb-tt-table{min-width:1260px;table-layout:fixed;font-size:12px;border:1px solid #000;}' +
        '.tb-tt-table td{padding:8px 4px;border:1px solid #000;}' +
        '.tb-form{padding:16px;display:grid;grid-template-columns:repeat(2,minmax(220px,1fr));gap:14px;}' +
        '@media (max-width:600px){' +
        '.tb-shell{padding:10px;}' +
        '.tb-activity-section{padding:8px 8px 10px;}' +
        '.tb-activity-title{font-size:18px;}' +
        '.tb-tile-strip{display:flex;gap:10px;overflow-x:auto;padding:2px 2px 8px;scroll-snap-type:x proximity;}' +
        '.tb-activity-tile{flex:0 0 122px;min-height:138px;padding:9px 9px 13px;scroll-snap-align:start;}' +
        '.tb-tile-caption{font-size:14px;min-height:38px;}' +
        '.tb-tile-count{font-size:30px;margin-top:14px;}' +
        '.tb-content{max-height:none;overflow:visible;}' +
        '.tb-form{grid-template-columns:1fr;padding:12px;gap:12px;}' +
        '.tb-table,.tb-table thead,.tb-table tbody,.tb-table tr,.tb-table td{display:block;width:100%;}' +
        '.tb-table thead tr:not(:first-child),.tb-table th:not([colspan]){display:none;}' +
        '.tb-table tr{border-bottom:1px solid #d6d6d6;padding:8px 0;}' +
        '.tb-table td{display:grid;grid-template-columns:minmax(96px,38%) 1fr;gap:8px;border:0 !important;padding:7px 12px !important;text-align:left !important;word-break:break-word;}' +
        '.tb-table td::before{content:attr(data-label);font-weight:600;color:#555;}' +
        '.tb-tt-table{min-width:0;table-layout:auto;border:1px solid #000;}' +
        '.tb-tt-table thead tr:first-child{display:block;}' +
        '.tb-tt-table thead tr:first-child th{display:block;width:100%;}' +
        '}' +
        '@media (max-width:360px){.tb-activity-tile{flex-basis:112px;}.tb-table td{grid-template-columns:1fr;gap:3px;}}';
    head.appendChild(style);
}

function getPrimaryButtonStyle() {
    return 'width:100%; min-height:58px; padding:10px 12px; font-size:15px; line-height:1.15; font-weight:600; color:white; border:none; border-radius:8px; cursor:pointer; transition:all 0.3s ease; box-shadow:0 2px 6px rgba(0,0,0,0.15); white-space:normal;';
}

function getActivityTileHtml(id, label, value, backgroundColor) {
    return '<button id="' + id + '" class="tb-activity-tile" style="background:' + backgroundColor + ';">' +
        '<span class="tb-tile-caption">' + label + '</span>' +
        '<span class="tb-tile-count" id="' + id + 'Count">' + value + '</span>' +
        '<span class="tb-tile-arrow">&gt;</span>' +
        '<span class="tb-tile-rule"></span>' +
        '</button>';
}

function setTileCount(tileId, count) {
    var counter = document.getElementById(tileId + 'Count');

    if (counter) {
        counter.textContent = count;
    }
}

function renderOrderList(ordersJson, tileId, title, noCaption, nameCaption, emptyMessage, errorMessage) {
    var salesOrders = [];
    var list = document.getElementById('salesOrderList');
    try {
        salesOrders = JSON.parse(ordersJson || '[]');
    } catch (error) {
        list.innerHTML =
            '<div style="padding:14px 16px; border:1px solid #d6d6d6; border-radius:6px; color:#a4262c;">' + errorMessage + '</div>';
        return;
    }

    var html =
        '<div class="tb-panel">' +
        '<div style="padding:14px 16px; font-size:18px; font-weight:600; border-bottom:1px solid #e5e5e5;">' + title + '</div>' +
        '<table class="tb-table">' +
        '<thead>' +
        '<tr style="background:#f3f4f6; color:#333; text-align:left;">' +
        '<th style="padding:10px 12px; border-bottom:1px solid #ddd;">' + noCaption + '</th>' +
        '<th style="padding:10px 12px; border-bottom:1px solid #ddd;">' + nameCaption + '</th>' +
        '<th style="padding:10px 12px; border-bottom:1px solid #ddd;">Status</th>' +
        '<th style="padding:10px 12px; border-bottom:1px solid #ddd;">Posting Date</th>' +
        '</tr>' +
        '</thead>' +
        '<tbody>';

    if (salesOrders.length === 0) {
        html += '<tr><td colspan="4" style="padding:14px 12px; color:#666;">' + emptyMessage + '</td></tr>';
    }

    for (var i = 0; i < salesOrders.length; i++) {
        html +=
            '<tr>' +
            '<td data-label="' + noCaption + '" style="font-weight:600;">' + escapeHtml(salesOrders[i].no) + '</td>' +
            '<td data-label="' + nameCaption + '">' + escapeHtml(salesOrders[i].name || salesOrders[i].sellToCustomerName) + '</td>' +
            '<td data-label="Status">' + escapeHtml(salesOrders[i].status) + '</td>' +
            '<td data-label="Posting Date">' + escapeHtml(salesOrders[i].postingDate) + '</td>' +
            '</tr>';
    }

    list.innerHTML = html + '</tbody></table></div>';
    setTileCount(tileId, salesOrders.length);

    //RV Start
    speakFoundCount(salesOrders.length, title);
    //RV End
}

function renderTTEntriesList(ttEntriesJson) {
    var ttEntries = [];
    var list = document.getElementById('salesOrderList');
    try {
        ttEntries = JSON.parse(ttEntriesJson || '[]');
    } catch (error) {
        list.innerHTML =
            '<div style="padding:14px 16px; border:1px solid #d6d6d6; border-radius:6px; color:#a4262c;">Unable to load TT entries.</div>';
        return;
    }

    var html =
        '<div class="tb-table-wrap">' +
        '<table id="ttEntriesTable" class="tb-table tb-tt-table">' +
        '<thead>' +
        '<tr>' +
        '<th colspan="11" style="padding:16px 8px; border:1px solid #000; font-size:18px; font-weight:700; text-align:center; background:#fff;">Pending Task List</th>' +
        '</tr>' +
        '<tr style="background:#d9e2f3; text-align:center;">' +
        '<th style="width:76px; padding:8px 4px; border:1px solid #000;">Entry No.</th>' +
        '<th style="width:92px; padding:8px 4px; border:1px solid #000;">Project Code</th>' +
        '<th style="width:110px; padding:8px 4px; border:1px solid #000;">Project Name</th>' +
        '<th style="width:92px; padding:8px 4px; border:1px solid #000;">Project ID</th>' +
        '<th style="width:104px; padding:8px 4px; border:1px solid #000;">Ticket ID</th>' +
        '<th style="width:520px; padding:8px 4px; border:1px solid #000;">Comments</th>' +
        '<th style="width:64px; padding:8px 4px; border:1px solid #000;">Hours<br>Spent</th>' +
        '<th style="width:84px; padding:8px 4px; border:1px solid #000;">Status</th>' +
        '<th style="width:116px; padding:8px 4px; border:1px solid #000;">Posting Date</th>' +
        '<th style="width:96px; padding:8px 4px; border:1px solid #000;">Assignee</th>' +
        '<th style="width:100px; padding:8px 4px; border:1px solid #000;">TT Entry Status</th>' +
        '</tr>' +
        '</thead>' +
        '<tbody>';

    if (ttEntries.length === 0) {
        html += '<tr><td colspan="11" style="padding:14px 8px; border:1px solid #000; text-align:center;">No TT entries found.</td></tr>';
    }

    for (var i = 0; i < ttEntries.length; i++) {
        html +=
            '<tr class="tt-entry-row" style="cursor:pointer;">' +
            '<td data-label="Entry No.">' + escapeHtml(ttEntries[i].entryNo) + '</td>' +
            '<td data-label="Project Code">' + escapeHtml(ttEntries[i].projectCode) + '</td>' +
            '<td data-label="Project Name">' + escapeHtml(ttEntries[i].projectName) + '</td>' +
            '<td data-label="Project ID">' + escapeHtml(ttEntries[i].projectId) + '</td>' +
            '<td data-label="Ticket ID">' + escapeHtml(ttEntries[i].ticketId) + '</td>' +
            '<td data-label="Comments" style="white-space:normal; line-height:1.45;">' + escapeHtml(ttEntries[i].comments) + '</td>' +
            '<td data-label="Hours Spent">' + escapeHtml(ttEntries[i].hoursSpent) + '</td>' +
            '<td data-label="Status">' + escapeHtml(ttEntries[i].status) + '</td>' +
            '<td data-label="Posting Date">' + escapeHtml(ttEntries[i].postingDate) + '</td>' +
            '<td data-label="Assignee">' + escapeHtml(ttEntries[i].assignee) + '</td>' +
            '<td data-label="TT Entry Status">' + escapeHtml(ttEntries[i].ttEntryStatus) + '</td>' +
            '</tr>';
    }

    list.innerHTML = html + '</tbody></table></div>';
    setTileCount('showTTEntriesButton', ttEntries.length);

    //RV Start
    speakFoundCount(ttEntries.length, 'TT Entries');
    //RV End

    var rows = document.querySelectorAll('#ttEntriesTable .tt-entry-row');
    for (var rowIndex = 0; rowIndex < rows.length; rowIndex++) {
        rows[rowIndex].onclick = function () {
            for (var selectedIndex = 0; selectedIndex < rows.length; selectedIndex++) {
                rows[selectedIndex].style.background = '';
            }
            this.style.background = '#fff2cc';
        };
    }
}

function renderTTEntryForm() {
    var list = document.getElementById('salesOrderList');
    var today = new Date().toISOString().slice(0, 10);

    list.innerHTML =
        '<div class="tb-panel">' +
        '<div style="padding:14px 16px; font-size:18px; font-weight:600; border-bottom:1px solid #e5e5e5;">TT Entry</div>' +
        '<form id="ttEntryForm" class="tb-form">' +
        getTextInputHtml('projectCode', 'Project Code', 'PRJ0191', 20, true) +
        getTextInputHtml('projectName', 'Project Name', 'Allianz-Aegis', 100, true) +
        getTextInputHtml('projectId', 'Project ID', '', 20, false) +
        getTextInputHtml('ticketId', 'Ticket ID', 'Ticket-1339', 30, true) +
        '<label style="display:flex; flex-direction:column; gap:6px; font-size:13px; font-weight:600; color:#333;">' +
        'Hours Spent' +
        '<input id="ttHoursSpent" type="number" min="0" step="0.25" value="0.5" required style="' + getInputStyle() + '">' +
        '</label>' +
        '<label style="display:flex; flex-direction:column; gap:6px; font-size:13px; font-weight:600; color:#333;">' +
        'Status' +
        '<select id="ttStatus" style="' + getInputStyle() + '">' +
        '<option value="Pending">Pending</option>' +
        '<option value="Completed" selected>Completed</option>' +
        '<option value="Cancelled">Cancelled</option>' +
        '</select>' +
        '</label>' +
        '<label style="display:flex; flex-direction:column; gap:6px; font-size:13px; font-weight:600; color:#333;">' +
        'Posting Date' +
        '<input id="ttPostingDate" type="date" value="' + today + '" required style="' + getInputStyle() + '">' +
        '</label>' +
        getTextInputHtml('assignee', 'Assignee', '', 100, false) +
        '<label style="display:flex; flex-direction:column; gap:6px; font-size:13px; font-weight:600; color:#333;">' +
        'TT Entry Status' +
        '<select id="ttEntryStatus" style="' + getInputStyle() + '">' +
        '<option value="Open">Open</option>' +
        '<option value="Submitted" selected>Submitted</option>' +
        '<option value="Approved">Approved</option>' +
        '<option value="Rejected">Rejected</option>' +
        '</select>' +
        '</label>' +
        '<label style="grid-column:1 / -1; display:flex; flex-direction:column; gap:6px; font-size:13px; font-weight:600; color:#333;">' +
        'Comments' +
        '<textarea id="ttComments" rows="5" maxlength="2048" required style="' + getInputStyle() + ' resize:vertical; line-height:1.45;"></textarea>' +
        '</label>' +
        '<div id="ttEntryMessage" style="grid-column:1 / -1; min-height:20px; font-size:13px;"></div>' +
        '<div style="grid-column:1 / -1; display:flex; gap:10px; justify-content:flex-end;">' +
        '<button type="button" id="ttEntryCancel" style="padding:10px 16px; border:1px solid #c8c8c8; border-radius:6px; background:white; color:#333; cursor:pointer; font-weight:600;">Cancel</button>' +
        '<button type="submit" style="padding:10px 18px; border:0; border-radius:6px; background:#0078D4; color:white; cursor:pointer; font-weight:700;">Submit</button>' +
        '</div>' +
        '</form>' +
        '</div>';

    document.getElementById('ttEntryCancel').onclick = function () {
        list.innerHTML = '';
    };

    document.getElementById('ttEntryForm').onsubmit = function (event) {
        var message = document.getElementById('ttEntryMessage');
        var hoursSpent = Number(document.getElementById('ttHoursSpent').value);
        event.preventDefault();

        if (hoursSpent < 0 || isNaN(hoursSpent)) {
            message.style.color = '#a4262c';
            message.textContent = 'Hours Spent must be 0 or more.';
            return;
        }

        message.style.color = '#444';
        message.textContent = 'Submitting TT entry...';

        Microsoft.Dynamics.NAV.InvokeExtensibilityMethod('SubmitTTEntry', [JSON.stringify({
            projectCode: getFieldValue('ttProjectCode'),
            projectName: getFieldValue('ttProjectName'),
            projectId: getFieldValue('ttProjectId'),
            ticketId: getFieldValue('ttTicketId'),
            comments: getFieldValue('ttComments'),
            hoursSpent: hoursSpent,
            status: getFieldValue('ttStatus'),
            postingDate: getFieldValue('ttPostingDate'),
            assignee: getFieldValue('ttAssignee'),
            ttEntryStatus: getFieldValue('ttEntryStatus')
        })]);
    };
}

function getTextInputHtml(fieldName, caption, placeholder, maxLength, required) {
    return '<label style="display:flex; flex-direction:column; gap:6px; font-size:13px; font-weight:600; color:#333;">' +
        caption +
        '<input id="tt' + fieldName.charAt(0).toUpperCase() + fieldName.slice(1) + '" type="text" maxlength="' + maxLength + '" placeholder="' + escapeHtml(placeholder) + '" ' + (required ? 'required ' : '') + 'style="' + getInputStyle() + '">' +
        '</label>';
}

function getInputStyle() {
    return 'width:100%; box-sizing:border-box; padding:9px 10px; border:1px solid #c8c8c8; border-radius:4px; font-size:14px; font-family:Segoe UI, Arial, sans-serif;';
}

function getFieldValue(id) {
    return document.getElementById(id).value || '';
}

//RV Start
function speakFoundCount(count, recordName) {
    var message = count + ' ' + recordName + ' found';

    if (!('speechSynthesis' in window)) {
        return;
    }

    window.speechSynthesis.cancel();
    window.speechSynthesis.speak(new SpeechSynthesisUtterance(message));
}
//RV End
function speakFoundTT(recordName) {
    var message = 'Hey Rishi Create Time Track ENtries';

    if (!('speechSynthesis' in window)) {
        return;
    }

    window.speechSynthesis.cancel();
    window.speechSynthesis.speak(new SpeechSynthesisUtterance(message));
}

function escapeHtml(value) {
    return String(value === null || value === undefined ? '' : value)
        .replace(/&/g, '&amp;')
        .replace(/</g, '&lt;')
        .replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;')
        .replace(/'/g, '&#039;');
}
