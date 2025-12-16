// @ts-check
let pollInterval;
let retryInterval;

function fetchActivePlayerData() {
    fetch('https://127.0.0.1:2999/liveclientdata/activeplayer')
        .then(response => {
            if (!response.ok) {
                throw new Error(`HTTP error! status: ${response.status}`);
            }
            return response.json();
        })
        .then(data => {
            // Process the received data
            console.log("Active Player Data:", data);
            // Set interval for regular polling (3 seconds)
            clearInterval(retryInterval); // Stop retrying
            pollInterval = setInterval(fetchActivePlayerData, 3000);
        })
        .catch(error => {
            console.warn("No active game. Retrying in 10 seconds.");
        });
}

export function startPolling() {
    fetchActivePlayerData();
    retryInterval = setInterval(fetchActivePlayerData, 10000);
}

export function stopPolling() {
    clearInterval(pollInterval);
    clearInterval(retryInterval);
}