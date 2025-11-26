let resources = [];
let filteredResources = [];

$(document).ready(function() {
    // Listen for messages from the game
    window.addEventListener('message', function(event) {
        const data = event.data;
        
        if (data.action === 'toggleUI') {
            if (data.show) {
                $('#container').removeClass('hidden');
            } else {
                $('#container').addClass('hidden');
            }
        } else if (data.action === 'updateResources') {
            resources = data.resources || [];
            filteredResources = resources;
            updateResourceList();
            updateStats();
        }
    });
    
    // Close button
    $('#closeBtn').click(function() {
        $.post('https://qb-scriptview/close', JSON.stringify({}));
    });
    
    // Refresh button
    $('#refreshBtn').click(function() {
        $.post('https://qb-scriptview/refresh', JSON.stringify({}));
    });
    
    // Search functionality
    $('#searchInput').on('input', function() {
        const searchTerm = $(this).val().toLowerCase();
        filteredResources = resources.filter(resource => 
            resource.name.toLowerCase().includes(searchTerm) ||
            resource.description.toLowerCase().includes(searchTerm) ||
            resource.author.toLowerCase().includes(searchTerm)
        );
        updateResourceList();
    });
    
    // ESC key to close
    $(document).keyup(function(e) {
        if (e.key === "Escape") {
            $.post('https://qb-scriptview/close', JSON.stringify({}));
        }
    });
});

function updateResourceList() {
    const resourceList = $('#resourceList');
    resourceList.empty();
    
    if (filteredResources.length === 0) {
        resourceList.append('<div class="no-resources">No scripts found</div>');
        return;
    }
    
    filteredResources.forEach(resource => {
        const statusClass = resource.state === 'started' ? 'status-started' : 
                           resource.state === 'stopped' ? 'status-stopped' : 'status-other';
        
        const item = $(`
            <div class="resource-item">
                <div class="resource-header">
                    <div class="resource-name">
                        ${resource.name}
                        <span class="status-badge ${statusClass}">${resource.state}</span>
                    </div>
                    <div class="resource-actions">
                        ${resource.state === 'started' ? 
                            '<button class="action-btn btn-restart" data-resource="' + resource.name + '">Restart</button>' +
                            '<button class="action-btn btn-stop" data-resource="' + resource.name + '">Stop</button>' :
                            '<button class="action-btn btn-start" data-resource="' + resource.name + '">Start</button>'
                        }
                    </div>
                </div>
                <div class="resource-info">
                    <span>📝 ${resource.description}</span>
                    <span>👤 ${resource.author}</span>
                    <span>🔖 v${resource.version}</span>
                </div>
            </div>
        `);
        
        resourceList.append(item);
    });
    
    // Attach action button handlers
    $('.btn-restart').click(function() {
        const resourceName = $(this).data('resource');
        $.post('https://qb-scriptview/restartResource', JSON.stringify({ resource: resourceName }));
        setTimeout(() => {
            $.post('https://qb-scriptview/refresh', JSON.stringify({}));
        }, 1000);
    });
    
    $('.btn-stop').click(function() {
        const resourceName = $(this).data('resource');
        $.post('https://qb-scriptview/stopResource', JSON.stringify({ resource: resourceName }));
        setTimeout(() => {
            $.post('https://qb-scriptview/refresh', JSON.stringify({}));
        }, 1000);
    });
    
    $('.btn-start').click(function() {
        const resourceName = $(this).data('resource');
        $.post('https://qb-scriptview/startResource', JSON.stringify({ resource: resourceName }));
        setTimeout(() => {
            $.post('https://qb-scriptview/refresh', JSON.stringify({}));
        }, 1000);
    });
}

function updateStats() {
    const total = resources.length;
    const running = resources.filter(r => r.state === 'started').length;
    const stopped = resources.filter(r => r.state === 'stopped').length;
    
    $('#totalScripts').text(total);
    $('#runningScripts').text(running);
    $('#stoppedScripts').text(stopped);
}
