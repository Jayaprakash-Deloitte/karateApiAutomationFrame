package noteApi;

import com.intuit.karate.Results;
import com.intuit.karate.Runner;
import com.trivago.cluecumber.core.CluecumberCore;
import com.trivago.cluecumber.engine.constants.Settings;
import com.trivago.cluecumber.engine.exceptions.CluecumberException;
import com.trivago.cluecumber.engine.logging.CluecumberLogger;
import org.junit.jupiter.api.Test;
import static org.junit.Assert.assertTrue;
import org.apache.commons.io.FileUtils;
import java.io.File;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import net.masterthought.cucumber.Configuration;
import net.masterthought.cucumber.ReportBuilder;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

class TestRunnerForParallel {
    public static final Logger log= LoggerFactory.getLogger(TestRunnerForParallel.class);
 String Tags="@Regression_test_case";
@Test
public void executeKarateTests() throws CluecumberException {
    Results results=Runner.path("classpath:noteApi/").outputCucumberJson(true).outputHtmlReport(true).tags(Tags).parallel(getThreadsToUse());
    generateReport(results.getReportDir());
    new CluecumberCore.Builder()
            .setCustomPageTitle("Note Application Test result ")
                    .setCustomParametersFile("src/test/java/config.properties")
                            .setLogLevel(CluecumberLogger.CluecumberLogLevel.OFF)
                                    .setCustomParametersDisplayMode(Settings.CustomParamDisplayMode.SCENARIO_PAGES)
                                            .setExpandBeforeAfterHooks(true)
                                                    .setExpandStepHooks(true)
                                                            .setExpandDocStrings(false)
                                                                    .setExpandOutputs(true)
                                                                            .setExpandSubSections(false)
                                                                                    .setExpandAttachments(true)
                                                                                            .setGroupPreviousScenarioRuns(true)
                                                                                                    .setExpandPreviousScenarioRuns(true)
                                                                                                            .build()
                                                                                                                    .generateReports("target/karate-reports",
                                                                                                                            "target/cluecumber");
    assertTrue(results.getErrorMessages(),results.getFailCount() == 0);
}

    /**
     * This method is used to generate cucumber report
     * @param karateOutputPath
     */
    public static void generateReport(String karateOutputPath) {
        Collection<File> jsonFiles = FileUtils.listFiles(new File(karateOutputPath), new String[] {"json"}, true);
        List<String> jsonPaths = new ArrayList<>(jsonFiles.size());
        jsonFiles.forEach(file -> jsonPaths.add(file.getAbsolutePath()));
        Configuration config = new Configuration(new File("target"), "NoteAPI");
        ReportBuilder reportBuilder = new ReportBuilder(jsonPaths, config);
        reportBuilder.generateReports();
    }

    /**
     * This method returns the maximum number of processors available to the virtual machine
     * @return
     */
    public static  int getThreadsToUse(){
        log.info("# of cpu : "+Runtime.getRuntime().availableProcessors());
        int cpu=Runtime.getRuntime().availableProcessors();
        int maxUseCpuForAutomation = cpu-1;
        int threadToUse=Runtime.getRuntime().availableProcessors() *maxUseCpuForAutomation/cpu;
        if (threadToUse < 1)
        {
            log.info("ThreadToUse {} is less then 1. Defaulting to single thread ",threadToUse);
            threadToUse = 1;
        }else
        {
            log.info("Thread count is : {} ",threadToUse);
        }
        return threadToUse;
    }

}
