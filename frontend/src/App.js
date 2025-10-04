import React, { useState } from 'react';
import { ethers } from 'ethers';
import './App.css';

// Your contract addresses
const STRATEGY_NFT_ADDRESS = "0x0Acca2D2C45174fdF1b83066f549Cce15Bd759F1";
const FACTORY_ADDRESS = "0x091449C7A85c478045EdDfD0695e579674bb2F8D";

function App() {
  const [account, setAccount] = useState('');
  const [provider, setProvider] = useState(null);
  const [agentWallet, setAgentWallet] = useState('');

  // Connect to MetaMask
  const connectWallet = async () => {
    if (window.ethereum) {
      try {
        const provider = new ethers.BrowserProvider(window.ethereum);
        const accounts = await provider.send("eth_requestAccounts", []);
        setProvider(provider);
        setAccount(accounts[0]);
        console.log("Connected:", accounts[0]);
      } catch (error) {
        console.error("Connection failed:", error);
      }
    } else {
      alert("Please install MetaMask!");
    }
  };

  // Create Agent Wallet (simulated for demo)
  const createAgentWallet = async () => {
    if (!provider) {
      alert("Please connect wallet first");
      return;
    }
    
    // Simulate wallet creation
    const mockAddress = "0x" + Math.random().toString(16).substr(2, 40);
    setAgentWallet(mockAddress);
    alert(`Agent Wallet Created: ${mockAddress}\n\n(In full implementation, this would call your Factory contract)`);
  };

  return (
    <div className="App">
      <header className="App-header">
        <h1>🚀 Autonomous Agent Wallet</h1>
        <p>Intent-Based Smart Accounts on Monad</p>
        
        {!account ? (
          <button onClick={connectWallet} className="connect-btn">
            Connect MetaMask
          </button>
        ) : (
          <div className="wallet-info">
            <p>✅ Connected: {account.slice(0, 6)}...{account.slice(-4)}</p>
            
            <div className="contract-info">
              <h3>Live Contracts on Monad:</h3>
              <p>StrategyNFT: {STRATEGY_NFT_ADDRESS}</p>
              <p>AgentWalletFactory: {FACTORY_ADDRESS}</p>
            </div>

            <button onClick={createAgentWallet} className="create-btn">
              Create Autonomous Agent Wallet
            </button>

            {agentWallet && (
              <div className="agent-wallet">
                <h3>🎯 Your Autonomous Agent:</h3>
                <p>{agentWallet}</p>
                <small>Ready for intent-based strategy execution!</small>
              </div>
            )}

            <div className="features">
              <h3>Key Features:</h3>
              <ul>
                <li>🎯 Intent-based autonomous execution</li>
                <li>🔐 MetaMask Smart Account powered</li>
                <li>⚡ Monad high-performance blockchain</li>
                <li>🏪 Strategy NFT marketplace</li>
              </ul>
            </div>
          </div>
        )}
      </header>
    </div>
  );
}

export default App;
