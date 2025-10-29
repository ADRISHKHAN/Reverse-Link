const axios = require('axios');

async function testWalletEndpoint() {
  try {
    console.log('Testing wallet endpoint...');
    
    // Try to access the wallet endpoint
    const response = await axios.get('http://localhost:5000/api/wallet/users/507f1f77bcf86cd799439011/wallet', {
      headers: {
        'Authorization': 'Bearer dummy-token'
      }
    });
    
    console.log('Response status:', response.status);
    console.log('Response data:', JSON.stringify(response.data, null, 2));
  } catch (error) {
    if (error.response) {
      console.log('Error status:', error.response.status);
      console.log('Error data:', JSON.stringify(error.response.data, null, 2));
    } else {
      console.log('Error message:', error.message);
    }
  }
}

testWalletEndpoint();