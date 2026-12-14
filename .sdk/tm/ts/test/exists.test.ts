
import { test, describe } from 'node:test'
import { equal } from 'node:assert'


import { InstaboxSDK } from '..'


describe('exists', async () => {

  test('test-mode', () => {
    const testsdk = InstaboxSDK.test()
    equal(testsdk instanceof InstaboxSDK, true,
      'InstaboxSDK.test() must return a client synchronously')
  })

})
