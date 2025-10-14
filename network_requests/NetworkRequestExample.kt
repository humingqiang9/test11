import kotlinx.coroutines.*
import java.io.File
import java.util.*

/**
 * 示例：使用 Kotlin 协程发起网络请求并保存结果到文件。
 * 此示例使用 `kotlinx.coroutines` 库。
 */
object NetworkRequestExample {

    private const val URL = "https://httpbin.org/json" // 一个公开的测试API

    @JvmStatic
    fun main(args: Array<String>) = runBlocking {
        val scope = CoroutineScope(Dispatchers.IO)
        val job = scope.launch {
            try {
                val response = fetchDataFromNetwork(URL)
                saveToFile(response)
            } catch (e: Exception) {
                println("网络请求或文件保存失败: \${e.message}")
            }
        }
        job.join()
        println("任务完成。")
    }

    /**
     * 模拟网络请求。
     * 在实际应用中，这里会使用像 OkHttp 或 Ktor 这样的库。
     */
    private suspend fun fetchDataFromNetwork(urlString: String): String {
        delay(1000) // 模拟网络延迟
        return "{\n  \"url\": \"\$urlString\",\n  \"message\": \"This is a mock response from the network.\"\n}"
        // return URL(urlString).readText() // 真实的实现（需要网络权限）
    }

    /**
     * 将数据保存到一个随机命名的 .kt 文件中。
     */
    private suspend fun saveToFile(data: String) {
        val randomFileName = "Response_\${UUID.randomUUID()}.kt"
        val file = File("/workspace/network_requests", randomFileName)
        withContext(Dispatchers.IO) {
            file.writeText(data)
        }
        println("数据已保存到文件: \${file.absolutePath}")
    }
}