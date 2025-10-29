const https = require('https');
const http = require('http');

// Services to verify
const services = [
  { url: 'http://localhost:5000/health', name: 'Backend API' },
  { url: 'http://localhost:3000', name: 'Frontend' },
  { url: 'http://localhost:8000/health', name: 'AI Service' },
  { url: 'http://localhost:4001/health', name: 'FX Services' },
  { url: 'http://localhost:5005/health', name: 'KYC/AML Service' },
  { url: 'http://localhost:4000/health', name: 'Payment Gateways' },
  { url: 'http://localhost:3001/health', name: 'Analytics Dashboard' }
];

// Function to check service health
async function checkService(service) {
  return new Promise((resolve) => {
    const url = new URL(service.url);
    const client = url.protocol === 'https:' ? https : http;
    
    const request = client.get(service.url, (response) => {
      if (response.statusCode >= 200 && response.statusCode < 300) {
        resolve({ name: service.name, status: 'healthy', statusCode: response.statusCode });
      } else {
        resolve({ name: service.name, status: 'unhealthy', statusCode: response.statusCode });
      }
    });
    
    request.on('error', (error) => {
      resolve({ name: service.name, status: 'unhealthy', error: error.message });
    });
    
    request.setTimeout(5000, () => {
      request.destroy();
      resolve({ name: service.name, status: 'unhealthy', error: 'timeout' });
    });
  });
}

// Main verification function
async function verifyDeployment() {
  console.log('🔍 Verifying Payment Reliability Engine Deployment...\n');
  
  const results = [];
  let healthyCount = 0;
  
  // Check each service
  for (const service of services) {
    try {
      const result = await checkService(service);
      results.push(result);
      
      if (result.status === 'healthy') {
        console.log(`✅ ${result.name}: ${result.status} (Status: ${result.statusCode})`);
        healthyCount++;
      } else {
        console.log(`❌ ${result.name}: ${result.status} (${result.error || `Status: ${result.statusCode}`})`);
      }
    } catch (error) {
      console.log(`❌ ${service.name}: Error - ${error.message}`);
    }
  }
  
  // Summary
  console.log('\n📊 Deployment Summary:');
  console.log(`   Total Services: ${services.length}`);
  console.log(`   Healthy Services: ${healthyCount}`);
  console.log(`   Unhealthy Services: ${services.length - healthyCount}`);
  
  if (healthyCount === services.length) {
    console.log('\n🎉 All services are healthy! Deployment successful.');
    process.exit(0);
  } else {
    console.log('\n⚠️  Some services are unhealthy. Please check the logs above.');
    process.exit(1);
  }
}

// Run verification
verifyDeployment();