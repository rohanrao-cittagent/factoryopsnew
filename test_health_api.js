
import axios from 'axios';

async function testHealth() {
    try {
        // 1. Get latest telemetry for D6
        const telRes = await axios.get('http://localhost:8081/api/v1/data/telemetry/D6?limit=1');
        const latest = telRes.data.data.items[0];
        console.log('Latest Telemetry:', latest);

        // 2. Call health-score endpoint
        const healthRes = await axios.post('http://localhost:8000/api/v1/devices/D6/health-score', {
            values: {
                temperature: latest.temperature,
                pressure: latest.pressure,
                vibration: latest.vibration,
                voltage: latest.voltage,
                current: latest.current,
                power: latest.power
            },
            machine_state: "RUNNING"
        });
        console.log('Backend Health Score Response:', healthRes.data);
    } catch (error) {
        console.error('Error:', error.response?.data || error.message);
    }
}

testHealth();
