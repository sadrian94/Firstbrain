'use strict';

const path = require('path');

/**
 * Central configuration for all Firstbrain skills.
 *
 * DATA_DIR controls where indexes, memory, embeddings, and changelog live.
 * Default: '.claude' (backward compatible).
 * Override: set FIRSTBRAIN_DATA_DIR env var to use a different directory.
 */
const DATA_DIR = process.env.FIRSTBRAIN_DATA_DIR || '.claude';

/**
 * Build a path inside the data directory.
 * @param {string} vaultRoot - Vault root directory
 * @param {...string} segments - Path segments after DATA_DIR
 * @returns {string}
 */
function dataPath(vaultRoot, ...segments) {
  return path.join(vaultRoot, DATA_DIR, ...segments);
}

/**
 * Build a path inside the indexes directory.
 * @param {string} vaultRoot - Vault root directory
 * @param {...string} segments - Path segments after indexes/
 * @returns {string}
 */
function indexPath(vaultRoot, ...segments) {
  return path.join(vaultRoot, DATA_DIR, 'indexes', ...segments);
}

/**
 * Build a path inside the memory directory.
 * @param {string} vaultRoot - Vault root directory
 * @param {...string} segments - Path segments after memory/
 * @returns {string}
 */
function memoryPath(vaultRoot, ...segments) {
  return path.join(vaultRoot, DATA_DIR, 'memory', ...segments);
}

module.exports = {
  DATA_DIR,
  dataPath,
  indexPath,
  memoryPath,
};
